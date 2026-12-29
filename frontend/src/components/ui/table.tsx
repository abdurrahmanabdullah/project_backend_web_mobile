import type { ReactNode } from "react";
import { cardClass } from "./card";

type Props<T> = {
  columns: { label: string; cell(row: T): ReactNode }[];
  rows: T[];
  empty?: string;
};

export function DataTable<T extends { id: string }>({ columns, rows, empty = "No records found." }: Props<T>) {
  return (
    <div className={`${cardClass} overflow-x-auto`}>
      <table className="min-w-full divide-y divide-gray-200 text-left text-sm dark:divide-gray-700">
        <thead className="bg-gradient-to-r from-cyan-600 to-blue-600 text-xs tracking-wider text-white uppercase">
          <tr>
            {columns.map((column) => (
              <th key={column.label} scope="col" className="px-6 py-3 font-medium">
                {column.label}
              </th>
            ))}
          </tr>
        </thead>
        <tbody className="divide-y divide-gray-200 dark:divide-gray-700">
          {rows.map((row) => (
            <tr key={row.id} className="hover:bg-gray-50 dark:hover:bg-gray-700/50">
              {columns.map((column) => (
                <td key={column.label} className="px-6 py-4 whitespace-nowrap">
                  {column.cell(row)}
                </td>
              ))}
            </tr>
          ))}
          {rows.length === 0 && (
            <tr>
              <td colSpan={columns.length} className="px-6 py-12 text-center text-gray-500 dark:text-gray-400">
                {empty}
              </td>
            </tr>
          )}
        </tbody>
      </table>
    </div>
  );
}
