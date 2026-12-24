Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798124043;
	b=tCKJ8kN7n4+CLvkvoyfbG5ST/T5wQyq65eo8us1/SNtb5PPa5oap2C7ugydDTnZdxcyr
	 h6SAM+CeigYT5eij9yHXg9SDMCUfWWbO+t1tPqUBKWM4FzjNpElu7MMFfgMqIydR7nL6x
	 VNWrMeO5hON/AagXiYVPDZyNnpjE+Zs8KhiQGr+n8dS/CwV8AvVAYo64rMl6xoL8H+VP5
	 86piZvyta3YZxOgro3J2/Gswc2XTAM+AsuoeOYoGiFjTv0NbiY/WCNfqvIjV+i/rImlsI
	 +zyggq2lhtfQRzgPDRVCkyafvgmYzep2847qY1jKvBUsza2u004R2nrr1fG6sG/NRXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124043;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wfRSSa+xOwhk5pa9hq8AkSZPmcFl5w7cELbsN+lTclw=;
	b=3I/+3rOUr+75wcUNatjhLlxVWn2wWedmh8EfYhCmbKwxitlsPY8ahw/pHK+EW22A4w3X
	 EiFzE74k2qGa/8I0rms5Sp3nPTyZr1mGtAbEKauzJeDmbqRkonsM0OND4CoYeQdb7iKDG
	 Kx1BAvCXQBzIMqxRlFX8o00c1L61mMcT7h1NoXHxajR1LPntKPHGOKqUtiiwkdbFu0fBE
	 6ngaxXqGGL6lCYikBdTj1SCQWTIhf3ag6AdGLh1JQbhoTZmHZJu83IBHBoJKykYXyWNno
	 c/cR+oUBJVHMrxfnWS6iF9RJiwTyn+IwMrWv3lKMDr3xmessK/5zww0UE1rqsihhOSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ntEDEtOh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.16
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazolkn19010016.outbound.protection.outlook.com [52.103.72.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58393606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 14:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58393606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ntEDEtOh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YRfIAmJJ4xYQ5c3mmQt2s7GQhLJTTn0ibWz6f3kzJIA534HU9z+TTtYCsHkibAZtK1jHyYpZgO+SzdqOwI757bUJQnIO+fe1k4W3pQF4VxDo/OngmplkHHmBN1sAq0U4exxey/xinlBlcvwLFGllnYpnHPCExzHSkAsgqFqMFVnw2Y7ZH9L7A4idyfm6rLpX9Rl8ZujdSxKiXnLPCs4gjExX0BhkxcTKuuKskGFYAA5LVIysGNSYvJ8wOn5iCwFSroZZDUf4t6CVB/Ec66CIwujRTY3pI7lijHgi51TA2+QcwOdnqHDa8GntEAKmzIvF+0702eK1CN8ATwqIp/7QdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wfRSSa+xOwhk5pa9hq8AkSZPmcFl5w7cELbsN+lTclw=;
 b=ridt/N0ZJVPl32Jecun21wcrOmEarkckj2fjHDpQctidk3KJwajp0OvqDk7u/hq268JK4rApzM3wJc0zVE/miGaMbfjxfh9yGq6bmOUxL4oitxDKZ/qTbqEVoEScHV0Sqz8U2r3sn8jJ4uPIqk9knd2661WA+p4+fDe5/pnDm37+AJu5XXKNmWe3aQTmAPOiZsHLjwInilUAFrNlUkNMOg0U3/mg0O1CAAMVLAU43r28muSK9emhYLldKVjYnVFJCjQ06Xgx6Yj2D4Prec82v1J2cmCIerrLwIGc9N1c07OL2G4SlXhdVkbow18Ga6kjJsnxKC1hDXHppmQzv9DMvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wfRSSa+xOwhk5pa9hq8AkSZPmcFl5w7cELbsN+lTclw=;
 b=ntEDEtOhWvR8ZZQ2ra1Py1lF+nzmOOcc3EYwcXN5YUnfRQAIP5PzfYB7SPnNqRFKhSw7e3NI2wxIY7yzRJTYQXcxDd0O0nH9YW3gvfloZOyjTlfJ/5TeKRVp2rBYXRgGo3MLklGvhGSNqY8zp3k+EgoJI3oPaVRJC+ldSoGXhDP6nI4AyDQGmdJkdiLQGi1gdC5UW9Ic3NOOOP35cwjALfB62UNvUA+lpZhUyeWh8yjozBCsOHBNahrjfGFpSrJjPLXc06RWc1zAnNt+R9l2O7LszNpYAya8KkW/OevAkA/1Dsodr4EJHen9iNG3alOiiSuC5rHjgdKW2adht4/pew==
Received: from SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:24c::11)
 by SYYP300MB480737.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:404::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 14:53:59 +0000
Received: from SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
 ([fe80::1c6a:c02f:24a4:eec0]) by SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
 ([fe80::1c6a:c02f:24a4:eec0%5]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 14:53:59 +0000
From: Zhu Tianhao <zhutianhao75@hotmail.com>
To: ntfs@lists.linux.dev
Cc: Zhu Tianhao <zhutianhao75@hotmail.com>
Subject: [PATCH v2] fs/ntfs: fix invalid name_offset when an attribute becomes sparse
Date: Thu, 24 Dec 2026 22:53:42 +0800
Message-ID:
 <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.51.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0049.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:115::20) To SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:24c::11)
X-Microsoft-Original-Message-ID:
 <20261224145343.19453-1-zhutianhao75@hotmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY0P300MB0312:EE_|SYYP300MB480737:EE_
X-MS-Office365-Filtering-Correlation-Id: bde0850b-c202-428b-6c69-08df61cdbd3d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|23021999003|24121999003|22091999003|261223233016899003|8022599003|19110799012|8060799015|12121999013|24021099003|5062599005|15080799012|260925184616899003|25010399006|3412199025|440099028|3071699003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?iC//A7y9Wee0pJ8wlBEQMruas2kH32Nmk9lpwihGTDvSOtzkzuZQMtYHeghb?=
 =?us-ascii?Q?SaO1tB5+81eT0Xv6Qfm8AycDLoQ+8S4pl92YRfP2lCtsVOVPW2Ikb19gwFNL?=
 =?us-ascii?Q?gvbPwWYv3/t3ty9bgvNKX8eLv3VdztH18D+dsVtWDP3O8FBnrRQhQb/pycqQ?=
 =?us-ascii?Q?srWRWD3EJaiFLxeqHahj1oUU8+ev2SwCqQwTM88bYxef22bnHps5Xt9qOUBS?=
 =?us-ascii?Q?KJCF5DE/rrkOTEuWbvtbcDEb9S+px0DavMGBKCxxRYq2UcaFPo9QrkNm53Y6?=
 =?us-ascii?Q?twawkJa7IPBM+p6OOZ/MA9S5HaKaHdt1RnnQIpVtFAuBBLDbuOo1PepOYRgL?=
 =?us-ascii?Q?M/pE0FkGbr7nWUTYXoKvCScIiPqbFbKYZQQFqZdiaq2Z9nHEoRTtEBP8L4fk?=
 =?us-ascii?Q?+/sGo0SozIwaq8YFf2QLwJRytGortWpUsHNt1uEk6HHFJ4G3x7FsyuK/42b6?=
 =?us-ascii?Q?jSpcxPv9SeyJU+hqtTr5p4wBtwRyApwIVxHD1EMBo+engmDVAX4wbocuVHQK?=
 =?us-ascii?Q?MT4Bs8teAaXVNhC/Sy4zfKWGecNCoighTOkz8R+sdXOr9qZuxNRGFyn9LmCw?=
 =?us-ascii?Q?cDxD9OVM9ljmsECgwCjPRUNvwuoEEkEgijfAF8NYoXPwUF3uSLOu3vFXDYkG?=
 =?us-ascii?Q?vs8h5HLWUssfnEPhtd+pSOM6oIBe8dfUYd9z1P6szWTb+uAdgWzb52KoQEJ8?=
 =?us-ascii?Q?Vd037e/2jcOeZPYoW+WnDrL33AVgBi+ECBShFjlSximlRmZrNPHFsl2PFmR8?=
 =?us-ascii?Q?RIc27dK6TwfzRKBVX8bIDelbR1FfBLZEJcpm/+IqXrC7gnRtbJwYug1vfj9w?=
 =?us-ascii?Q?85RKrFdhIHqnpvGBG8ALmF/K4VCBsT87uxO3DtrqDn9sZz4ttfdfhiIU6Mss?=
 =?us-ascii?Q?ZY4DAlNB9qnP1Kh55GBNC9vIJ37Sze1sVJGOeYF0n6+t3Va8c5rXL2F9AxXS?=
 =?us-ascii?Q?aFX91vThgQEtZRcJw1WYiTaTpQW9MJQjpi7G6H9wiTI5cWPl4xgU8y7octTz?=
 =?us-ascii?Q?kFJ4JFtBfejniqeeYLXlrf/4+M0XADMYC8Q9QWqYVVqbE+jngT55IQTCbUyT?=
 =?us-ascii?Q?oD/mzp+Z8IwFnC/ZXLC2Slbp0b3/bg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qno1CYgDnkNt1BkYgKljS09jWX6+uNU7MArjIFkmKm5SWof+Wajb6HgEmeSC?=
 =?us-ascii?Q?OD6/8ilOrVN7k0kCjKPgPFOGhsyeW1Q6hUS6WYf4NK49XZCEsp19JWpzuuaV?=
 =?us-ascii?Q?oTv9u3mqDacgQ447WM1AWPNxEPPyuQ9PT3hDz6GkX95IzD5Sx4BgVmJZO5NQ?=
 =?us-ascii?Q?OvKnvvCYYfZiegDSC4CR6Hu4fvc5t3spVBxM+s9GDiMsVJkvCGyNDL1adPp5?=
 =?us-ascii?Q?RH6ZqA9ZX8RP7mv1YIP5JVrLI+YNhxB9thhUEpdYU2ZzMkLHDQ1n4F7G1pIA?=
 =?us-ascii?Q?auXHDoD1AIPQHpy2EMtg/CnuddYTewAElxFWBjx9dfZ7taWjkZ834DRkJHiy?=
 =?us-ascii?Q?HD2RPfYUCuKc3T+gO3q3yxA6SK1lNOGc8c1S+vqPweXvsiLRttYXG5qWD2oC?=
 =?us-ascii?Q?ltijLqQ1Z5SbnrtfARNFg5I1eOM8+QVr0sSDiCJsFAhFR1UOnI1Nv18/cX4c?=
 =?us-ascii?Q?qeBmpWTkFcF6H4WtfHZALZHM99wlSz7FY8YIaucIGPitu66HmX3r/S8Fi0oH?=
 =?us-ascii?Q?VTS/pe0brywy3UmCMu/pNkn7tcNmtQ1WfuTAPpNrwNj30nk2Emd4v95M4mhO?=
 =?us-ascii?Q?zesuzGM1M1hgxn2uXQBDhKBn+0BuR/PetRauysCCc/OkdMx+QkPNouWlRjwt?=
 =?us-ascii?Q?FZkA2CwWzyhCBfYyULf5Ed/bXumSYacyU33ybuwNMAOi27cRG+xSDd3MjEjN?=
 =?us-ascii?Q?SlCJ4AUtPi1hV0wSRKXa0veb3WkpNVplmcVkq+wz5ILZsfY5tvctRMcWgQrK?=
 =?us-ascii?Q?4W4FYTeSwk1hTh6GA/Y1Kh2KJE/vzYJ56N5hbeaERBAK/QKzs8a7i8eiOem2?=
 =?us-ascii?Q?XIaeXQKjrbMUGBsrjIq6ZqYfKjHrI+EqOXkYaC0nywFTtjT4uGK/KPUO7Wyy?=
 =?us-ascii?Q?hdP++frD3423FyhJvjnL0HVKctxzliZ+pDOWqrqgSToefQ/hbz/YsfvAreDK?=
 =?us-ascii?Q?OXHAkcZ1Au/pu2ZbHN1DAv6AI6mc1S0YziLtK58qC5awdeZvWG+zEpY3Sva0?=
 =?us-ascii?Q?LQaMmzgo2xssvFmN0N64LhgwVysbfVKc7DqEjXhcFF6jOxE88dVAJVat+fIc?=
 =?us-ascii?Q?thfbeIt7kifbyeAyS6Kd1MgwFPQMGnkAPY21Hk1PYpCAWQyM7jF2e+jQHYKc?=
 =?us-ascii?Q?03GjRGBy0WPhbQHQk5im2Cnze0YbSy9yLnQ6wPugOdHprLYefIPCAb7NVdYc?=
 =?us-ascii?Q?8vgnqP+e+QWzY5cQIFXlL94KC1sC4QFmO4Jm+rxS3+4IIKaEpVmgEb+HNf0+?=
 =?us-ascii?Q?XxoffCfN1nt21t/kjt66vdGeO5dljAxKeF5sbo/QcaC0+xo6Oz/ESc2fwmxk?=
 =?us-ascii?Q?Pj6uCCSj7IZxfMatgsfn0ZGaE+JpD4Z0TvV/X3Nm67NYH9BnHacmnlZheZ20?=
 =?us-ascii?Q?3ZCah8N0f4KAFAnCvjru9RUilEsaAg9NQbNsxX9QHulDvZBnrwjZgeRxHHMr?=
 =?us-ascii?Q?NV2nl9Mdhin9mvMO2n2dyJlyiL6I9tHs?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: bde0850b-c202-428b-6c69-08df61cdbd3d
X-MS-Exchange-CrossTenant-AuthSource: SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 14:53:58.8963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SYYP300MB480737

ntfs_attr_update_meta() converts an attribute between plain and sparse
layout by shifting name_offset and mapping_pairs_offset by 8 bytes (the
size of compressed_size).  The shift is relative: it assumes name_offset
already equals the size of the non-resident header, as written by
ntfs_non_resident_attr_record_add() (0x40 plain / 0x48 sparse).

That assumption does not hold for attributes created by Windows, which
writes name_offset = 0 for unnamed non-resident attributes.  An unnamed
attribute has name_length == 0, so the memmove() is a no-op, but the
unconditional name_offset += 8 still runs and writes 0x8 -- an offset
that points inside the non-resident header.  mapping_pairs_offset is
correctly moved from 0x40 to 0x48, so the Linux driver reads the runlist
fine and reports no error, while Windows chkdsk rejects the attribute:

  Attribute name of type 0x80 and instance tag 0x3 has a conflict in its
  mapping pairs. The attribute name offset is 0x8, length is 0x0, and the
  mapping pairs offset is 0x48.

chkdsk then deletes the $DATA attribute, clears the stale sparse flag in
$STANDARD_INFORMATION and inserts an empty $DATA attribute, which makes
the file size collapse to zero even though all data clusters are intact.

Note that ntfs_non_resident_attr_value_is_valid() (a83e82b0ec3a, "ntfs:
validate non-resident attribute offsets") deliberately validates
name_offset only when name_length is non-zero, because name_offset = 0 is
valid for an unnamed attribute.  ntfs_attr_update_meta() contradicts that
convention by shifting name_offset unconditionally; the reverse direction
already avoids the underflow with "if (name_offset >= 8)".

Reproducer:
  1. In Windows, create a plain (non-sparse) file on the volume; Windows
     writes name_offset = 0 for the unnamed $DATA attribute.
  2. Boot Linux and punch a hole in the file with
     `fallocate -p -o 0 -l 32M <file>` so its runlist becomes sparse.
  3. Reboot to Windows and run chkdsk (scan only).
  Dump of the $DATA attribute shows name_offset = 0x8, mp_ofs = 0x48
  and flags = ATTR_IS_SPARSE, while the runlist remains self-consistent.

Keep the existing name_offset when it is 0 (Windows layout) and only
shift it for the layouts where it actually points to a name or to the
end of the header.  The memmove() of the name needs no change: with
name_length == 0 it already copies zero bytes.
mapping_pairs_offset still has to move by exactly 8 bytes, since the
compressed_size field appears at 0x40 and the runlist must start at
0x48; this keeps the "length - mapping_pairs_offset == 8" space check and
ntfs_attr_record_move_away(ctx, 8) valid, so no space-budget changes are
needed.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Assisted-by: WorkBuddy:Hunyuan Hy
Signed-off-by: Zhu Tianhao <zhutianhao75@hotmail.com>
---
Changes in v2 (Sashiko AI review):
- [Low] a83e82b0ec3a modified ntfs_non_resident_attr_value_is_valid();
  there is no ntfs_attr_record_is_valid() in fs/ntfs/.  Fix the name.
- [High] Keep the relative 8-byte shift instead of recomputing and
  8-byte-aligning mapping_pairs_offset, so the growth stays exactly 8
  and the existing space check / move_away(8) remain correct.
- Leave both memmove() calls untouched; a zero name_length already
  makes them no-ops.

 fs/ntfs/attrib.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3846,7 +3846,16 @@
 				(u8 *)a + le16_to_cpu(a->name_offset),
 				a->name_length * sizeof(__le16));
 
-		a->name_offset = cpu_to_le16(le16_to_cpu(a->name_offset) + 8);
+		/*
+		 * Windows writes name_offset = 0 for an unnamed attribute
+		 * while this driver writes the header size.  Keep the
+		 * Windows layout instead of turning 0 into 0x8, which
+		 * lands inside the non-resident header and makes chkdsk
+		 * reject the attribute.
+		 */
+		if (le16_to_cpu(a->name_offset))
+			a->name_offset =
+				cpu_to_le16(le16_to_cpu(a->name_offset) + 8);
 
 		a->data.non_resident.mapping_pairs_offset =
 			cpu_to_le16(le16_to_cpu(a->data.non_resident.mapping_pairs_offset) + 8);
-- 
2.51.0
