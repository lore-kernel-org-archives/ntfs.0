Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087332;
	b=nqt3/bY6MeytpGTbUlouBGhhIp7uVMT730IH7RXGvX0A8GmRk9+icHda+mYFqc3rLsxV
	 hfZzqruPS7eyBvgqc3SrHODsAEI77Xv4BVn08f7TFxaZTjHtRrthn/RS64CLDV1rswXd5
	 P4YQl7ICRT/shIv1NULzR3EKSqY2lnJg5vQfm8g5ij7bf/IYXCmv2VKDGPWLgVGgTRiXG
	 RgsfdMrrf7sOANySROs9CpsCi+SKll0trKpNK5GY0nbvNIqzBQ0HQdOSnjJOI1etqPf9s
	 U+ISCajn73BSmjrjc3mrt6K/v6xO3m7weRS9u8FeYG5nNdZ5CcLm2IKJfI5oZgANMLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087332;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2TJwuNWImzaT0N9cDHxe5RSjSaZefQpu9tHqeWu0RLI=;
	b=fkZgmNYGH5ApNQZU3/7+lOYAfFruh9BEAWIdSvdiWf3ySRz6hZxqFYupMhRThJPr5/i6
	 nZ0cHmBS1USRCCuV83Q2GNlrrBWyer4bbk/kgUaDidrqfDZF1zS3COxD8gYsfJNhGEnVh
	 gfg2w9P29nX0//JoXCqFFo6kV+mu3o+Ovw324+AkMaJvDlFrV7tnf62Ov0EjCuyjElnnA
	 nP867S+tM9L+RRRf7r/cA/bmrZBcnHwrPqIL2B9w6lReWNWovJFVXrKOM+qBOacwV07zl
	 Odb2nWFcEMcrsjiKpCIIgFHXV7DAGtBA39uF27EYQc2cjNQkdcp+KBsZLNgX8EuJUrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=usa2R92L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.1
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazolkn19010001.outbound.protection.outlook.com [52.103.73.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF412606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 04:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF412606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=usa2R92L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HOeo5yKOMb/ufw/Fs8XXl5QQVBareQP2+1gxrH47czD2vandMb10u71++sv+b2BCDzIhVeRSSEslvBE9n5wzQNUK0mPbWcYM7tm8jzr/e/YVJ54aTH5b4inT/pmw6ejVPgxw+ytzBGCe7ugEDKUmW3jGHG+fsAb7LPv0093bt6WLYsNjHQjHAqe5JcnUQCzrpGN68cBDNmB196/msjrDSUsiJHUO3kqaPOE+Lf3IVW647KF4QjGHYKmxkCzQWwlay4w/TsxhvDJXk9bdetTqc9xt+mUwvkal2LAEyTsvn4zfCilQrZsd4hA7iD3LkQaAuzZEy3PpNUSlETUY5XJSdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2TJwuNWImzaT0N9cDHxe5RSjSaZefQpu9tHqeWu0RLI=;
 b=keUb7W2s341nqW+Kb083Nfp9Nlj1L8TC9jQ3ZLCJFhzror1g2whtu1uhk2dSRMyDwTLJUfIzVqtIGMA9UAn6amvAcdZ4LOQZvfMZwMHxDDAJRW8lcUDtYSt4qEMz5rUeLhEU0M9LAPazeK8ceeg7IOtHnNXDQNkMwnES7mvS9aU0WX9BvJmXwYluRTuZn1rdhkGRQC3PGBcPXKV9CHlW/cQ3pW6esWFXAVUqyO4/qprdf7cmSat85Ol0oe0cN1F1REEzUzQqv/zg6c8j60XxRmObyzNepnLXsD23CSeiQ4O03z+nycqxn2BgWqip0F4WRAnRgsvGHUawOfuHM88C8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2TJwuNWImzaT0N9cDHxe5RSjSaZefQpu9tHqeWu0RLI=;
 b=usa2R92LrUCMR1pDkzlMogQ4U2CrPXYB/wjWT37N0V7/9UXTOzQHy6u09sLoEmNgLiwG4HtFdv9RWX1wkSJM2DY/RQ9JpPWX9DHiKrc/eEIDdraLoimC3s1G74MKCvJ6/jGPeP05F0StAO+oUdnT3BfbsFcmbQGP22jwZ/NCPixnyEXgObT2WdQkUbJszHGQolmkk/iWbIxOAOSbLXSN8WrhNbMAba3bK0VBU8LaN7uRWe0EY2DJOFAjerb5gZsvj6CMwYSlMQT+nOWR00yG4XaOheCJcomO10NrK15VRLcokLHD1zPwVBh2gOQ+IC5h0LajdCJq9hPlFYK80DUy1Q==
Received: from SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:24c::11)
 by MEUP300MB0329.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:21a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:42:07 +0000
Received: from SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
 ([fe80::1c6a:c02f:24a4:eec0]) by SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
 ([fe80::1c6a:c02f:24a4:eec0%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:42:07 +0000
From: Zhu Tianhao <zhutianhao75@hotmail.com>
To: ntfs@lists.linux.dev
Cc: Zhu Tianhao <zhutianhao75@hotmail.com>
Subject: [PATCH] fs/ntfs: fix invalid name_offset when an attribute becomes sparse
Date: Thu, 24 Dec 2026 12:41:51 +0800
Message-ID:
 <SY0P300MB03126739BB051930E2F33FA1DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.51.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0066.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::10) To SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:24c::11)
X-Microsoft-Original-Message-ID:
 <20261224044151.8209-1-zhutianhao75@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: SY0P300MB0312:EE_|MEUP300MB0329:EE_
X-MS-Office365-Filtering-Correlation-Id: e5f377bb-4c8a-43ad-fb0f-08df6178438d
X-MS-Exchange-SLBlob-MailProps:
	30ekHghIwFoGqEgxaY/OAvK55SjXyV7lzkBPBl89EBcnv8EPq42zWe51Ug/Zbk7O55Ixix4q+sNQjKAFv1siaNRgSuAOYl+Vl7kkKylfmce+BV/v/jDWqq6QLXvXhRsVliCHlRE3m0mXYXNMjKMEhoLu1Spc1b8S3ml0UKv8SuswseXlDoK9OtZAaV7m8G8K1xLz9yAKcqJOqvALwuUyibeMHn7PeHPFuz/22qbxVx0qQHNmfx3a3riFDV5EquVhvpht8YLPS54bGaAH2fhxbjeJLW6jPF62zccpgMLkpfqcTnsyA1FVP6SjrBhcmIqY36ks1doWy+ec6ovzQZLJK92B0bRs2rBryOzupiY3bH7KNxNzGxRYAGZKdPsOhC+g17ji94eMxXe4Wo50K88FQFvnWmiRONN7x73V/pJxvIjkPIDxbj8Rkmpnnp/DG24DmBOep3epSh8ZBdtyn94lya8OwOLQq651p8NnBvhMuZmFyccbJ8nYDn1+rWSqzUeWY7qbZMzZIWBivPV5TQwPrmNz8CZcgQlG0dR3E5v8AshGYaZkwL8AwzZ/bep4qln8rfrf7a+y1iN2vIIhnbsP7Z/2KWywpU4/orHUv3sivq6jWq+t7ZwwIylGUCwPYxEUwagWWrV3IN9oHlqwWu0xIX0ZFHBIG6lsNOPq29AZzuLYV068Xas4RxXj+ELOVNgdozSB+uDrFop6AElv3RhQAsE2ovZL8REnLUTdupuauu/8IJHM0yd5wZieQVOn2GP7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|5062599005|5072599009|23021999003|8060799015|19110799012|261223233016899002|25010399006|15080799012|260925184616899003|24021099003|24121999003|22091999003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?zvBcq/IaRY8zPT9ccUvH+JkuO1cjn7Zxap4M/TXqs5926nHoZ5LYYOwmBbZr?=
 =?us-ascii?Q?xeWaHc5wh4g3auT5K5JHgnOvYo9BqCaV0rkqyDrL/pcw8Mn2ANqLlRPyKrsX?=
 =?us-ascii?Q?9/cUvuEBEISxBtr/IewEHI7kIJ3Yc0jz9a+pMi1kMz0PX2tGSK4CxMzdhVyq?=
 =?us-ascii?Q?OHfwvyMqG0gjmJMoVmwNj00j3g9CYodqQQOBd2eLxyFnbTdxucsoVdSjwTdw?=
 =?us-ascii?Q?xfvIEi2DA7wIF9deLUz/Mcp8PB4Q7l5AzVsfRzM0nseeuUdEzWKpE5Sbp9yv?=
 =?us-ascii?Q?FvrpJM78i65tKcn4MaM/eRmZ8meJOYDZcbwVlaodQEszVDPVHL3wdSkCKjPB?=
 =?us-ascii?Q?5j8SqjvlHmk2cYTA6tKQDyz1g6qoA79s2TMU6IJqYk4B3vqco4Ol9nRK74Rb?=
 =?us-ascii?Q?HxFzSzI3JRC+b9Ti4msyIBd8V762nENXLKdH3RUvraPzphvRbbFvEghfpQQE?=
 =?us-ascii?Q?vs7+wNYodTmMsNy1spWc6y5NNKZWVp8LWqN6UmRl7E/eIqlSFSork0yAuO1y?=
 =?us-ascii?Q?xNL3c0MpASwtdrVIGnnaVBssM3DSuQ5x9vGlLLzASD8ZHFYhSv2aMsSGaGlr?=
 =?us-ascii?Q?nZ+Vap/Vf5+Gz6xAo7njHRHk/uVAQMvJ+YwoYi5kJCBp5QYCYpidrB+IcHiV?=
 =?us-ascii?Q?9PDGzJde13iIOb41o6eCts6c4ul6jH6Uo4Yc1gfN6YvzOKc9kEK+Ol4pviee?=
 =?us-ascii?Q?EZ+Ce1o/AxWV20sxUeas3xnZZozQVFhMT5qlqpdxf1ZXnqmLX9IQnms/GHgY?=
 =?us-ascii?Q?t73TMkhATkwgxmlJJz0aixCqAD8MYPbDKXB+MTYQSYSuv0fq0MxoraxTmvCE?=
 =?us-ascii?Q?jtOKLBRqVobTwCodO4q5rBmlaPrMr0+NjEliZEouxVB/+CO9lBRonYZ0tKmJ?=
 =?us-ascii?Q?8qf06QPRiWP+si0CjlM+RhFrslIC3Ot/ht0KmBCoBaf+Eg4dfMjzdOkFTKT/?=
 =?us-ascii?Q?yRQKkxh62ZHm2ynvVu+OWs4HAGpdYE8REmzcwsLpzKc60jhxdnJxDK96iLk7?=
 =?us-ascii?Q?86cu6vHw0kFi3WR3oJW/bdj7zVBVqHPuIsV8xEUB12jWiz1N76iVwCfQCAry?=
 =?us-ascii?Q?a4tsDfva?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A+MwHhHlvLtwWuH2lMok4Yw0+w2oVNlABn/eZJgLPADz+C9Tnz/owZvoQMVf?=
 =?us-ascii?Q?Dw0QcmaJz46K9ptchNzwmxX9wwUYbBVFqc8cvyA6oqXjSfOBALoA6+bnwS5S?=
 =?us-ascii?Q?/K9RCDPpNwhyjnMNDuThnVuR6Js06UQ5o1aFVtS0JuzpKQHtUKPd+PHzoKQP?=
 =?us-ascii?Q?GyUtRv8ftzA1IIj9mKPR5zaF6UayrRTWcTp/IxtMXLhOvi2d9R5EHuT3bN++?=
 =?us-ascii?Q?V7Q9t6aJXTkdy8QMm/2o3vthrgimuqu6YRU++P7yTnMO1v8zNjagpqXlwg9Y?=
 =?us-ascii?Q?qQrMXsl50PJ+rZLxWf7KiqSPHvqz0fOIv9M76L2STOf9q1hJ8ClwTDG8KlfX?=
 =?us-ascii?Q?2qDbU0/5lzJhttS9hx7akMasZzqMy3HZY+8RENA/cf0MMe6xl+hTwfJ/EZNY?=
 =?us-ascii?Q?sNqozlHxq1VPiLBCnKap1LZDRuBHL1b1SbmI1HYy3Ewvnm0RCceubI8ZD4A6?=
 =?us-ascii?Q?injigzuNUnHMvk3hLJrZ0hC7UuP8Yd1wHumLISXeoVwfHfKGo/eL8dEI9dWv?=
 =?us-ascii?Q?C7zMgLbzW+/Lk/1FRCZ9dkrUAXwfpN3JoGpkVhHx6XNEZObq7NKoMeQ9enbv?=
 =?us-ascii?Q?Kzh+wk/wiYNdu/peWbylunlkXNYSIpmhWhPMHD53viaE1ikjVzMTmz/il34W?=
 =?us-ascii?Q?hnmIPPTDoj1IaeANC38TcsjOLh0YwNdjhzKQYgL/i2wE+DQy9k2ZfBXXVAwK?=
 =?us-ascii?Q?6UrqIUBUCpuLfOMR67gcoZx/EkY0menD7loySGut6hVm7TFvhoHjLlJlV0mj?=
 =?us-ascii?Q?i+mxDeN/8o6y0FIcL309YWMAqFN12oOun2ALZz3roAGRNAiafW4bm3p7ueSF?=
 =?us-ascii?Q?F5DyMjJvDdD1KucuJ6r7u0Jkf06tF28pfviiP4qrE1+GcLX6jpW0SB9ngz4r?=
 =?us-ascii?Q?BmE7MV8xgeTkDmZZZ8TBZTlzgRbysbS00zsORmlmd7zMwZY+RJ/+irPrJq+N?=
 =?us-ascii?Q?0/zJyejcKIAfrsefKZEMqpy0CO6WKK48x3PtJ7JXXx34Y1vih5s1hZeQSBhi?=
 =?us-ascii?Q?kFaAaGh8Quqx9eUfg6dHG3HcVLW4WSt4lp++ZeQE23hkxavg3sWqP069HBH9?=
 =?us-ascii?Q?mP3+k92nq1Tn0fQEdD6KdMi4F2obaBcnupKk4esyItFPCQTyXYxbfqiiKCbI?=
 =?us-ascii?Q?WcjoXIAOr+eUwtL6/26UhEdvVBwHJDAVH4+GHF7EQoJ2Q/uwKW7TcjRaWDC1?=
 =?us-ascii?Q?uSp8fY0z5s3x+M1trQ/HJFuTwIV0u63kwCutTu/duRj2Jz3xu22b6FhBLedx?=
 =?us-ascii?Q?ve8+6+6z4n1ah5ApSpoocevTbsdOkoJ9fMkfl8PDQ6InVlZQgqcKrxq/tB44?=
 =?us-ascii?Q?2chOpWOqyO1vm6oFd08MmqftGe4FP4AQ/g8swmgi4RqGaTA+adHSM0EVyfIM?=
 =?us-ascii?Q?mwMKzRoI4wFmDp4hUcC67C56fj9G+7Ktj2LW0q4lsHGacqs9vdoFE09JUOsZ?=
 =?us-ascii?Q?n8ShhhBcP4iRys1+4RdcKOy4qqPyIBIcquPyaUcT+kCW+njPrOwdsA=3D=3D?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: e5f377bb-4c8a-43ad-fb0f-08df6178438d
X-MS-Exchange-CrossTenant-AuthSource: SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:42:07.0363
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MEUP300MB0329

ntfs_attr_update_meta() converts an attribute between plain and sparse
layout by shifting name_offset and mapping_pairs_offset by 8 bytes (the
size of compressed_size).  The shift is relative: it assumes name_offset
already equals the size of the non-resident header, as written by
ntfs_attr_make_non_resident() (0x40 plain / 0x48 sparse).

That assumption does not hold for attributes created by Windows, which
writes name_offset = 0 for unnamed non-resident attributes.  An unnamed
attribute has name_length == 0, so the memmove() is a no-op, but the
unconditional name_offset += 8 still runs and writes 0x8 -- an offset
that points inside the non-resident header (0x8 is the non_resident flag
itself).  mapping_pairs_offset is correctly moved from 0x40 to 0x48, so
the Linux driver reads the runlist fine and reports no error, while
Windows chkdsk rejects the attribute:

  Attribute name of type 0x80 and instance tag 0x3 has a conflict in its
  mapping pairs. The attribute name offset is 0x8, length is 0x0, and the
  mapping pairs offset is 0x48.

chkdsk then deletes the $DATA attribute, clears the stale sparse flag in
$STANDARD_INFORMATION and inserts an empty $DATA attribute, which makes
the file size collapse to zero even though all data clusters are intact.

Note that ntfs_attr_record_is_valid() (a83e82b0ec3a, "ntfs: validate
non-resident attribute offsets") deliberately validates name_offset only
when name_length is non-zero, because name_offset = 0 is valid for an
unnamed attribute.  ntfs_attr_update_meta() contradicts that convention
by shifting name_offset unconditionally.

Reproducer:
  1. In Windows, create a plain (non-sparse) file on the volume; Windows
     writes name_offset = 0 for the unnamed $DATA attribute.
  2. Boot Linux and punch a hole in the file with
     `fallocate -p -o 0 -l 32M <file>` so its runlist becomes sparse.
  3. Reboot to Windows and run chkdsk (scan only).
  Dump of the $DATA attribute shows name_offset = 0x8, mp_ofs = 0x48
  and flags = ATTR_IS_SPARSE, while the runlist remains self-consistent.

Fix by recomputing name_offset and mapping_pairs_offset from the actual
header size, as ntfs_attr_make_non_resident(), ntfs_attr_make_resident()
and ntfs_new_attr_flags() already do, instead of shifting by 8.  Only
move the name when name_length is non-zero.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Assisted-by: WorkBuddy:Hunyuan Hy
Signed-off-by: Zhu Tianhao <zhutianhao75@hotmail.com>
---
 fs/ntfs/attrib.c | 47 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 17 deletions(-)
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3610,6 +3610,34 @@
 }
 
 /*
+ * ntfs_attr_set_sparse_layout - set attribute header layout for sparse state
+ *
+ * Recompute name_offset and mapping_pairs_offset from the header size rather
+ * than shifting them by sizeof(compressed_size).  Windows writes 0 as the
+ * name_offset of an unnamed non-resident attribute, whereas this driver writes
+ * the header size; a relative shift produces 0x8 for the Windows layout, which
+ * points inside the header and is rejected by chkdsk.
+ */
+static void ntfs_attr_set_sparse_layout(struct attr_record *a, bool sparse)
+{
+	u16 name_ofs, mp_ofs;
+
+	name_ofs = (offsetof(struct attr_record,
+			     data.non_resident.compressed_size) +
+		    (sparse ? sizeof(a->data.non_resident.compressed_size) : 0) +
+		    7) & ~7;
+	mp_ofs = (name_ofs + a->name_length * sizeof(__le16) + 7) & ~7;
+
+	if (a->name_length)
+		memmove((u8 *)a + name_ofs,
+			(u8 *)a + le16_to_cpu(a->name_offset),
+			a->name_length * sizeof(__le16));
+
+	a->name_offset = cpu_to_le16(name_ofs);
+	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(mp_ofs);
+}
+
+/*
  * If we are in the first extent, then set/clean sparse bit,
  * update allocated and compressed size.
  */
@@ -3684,14 +3712,7 @@
 		a->flags |= ATTR_IS_SPARSE;
 		a->data.non_resident.compression_unit = 0;
 
-		memmove((u8 *)a + le16_to_cpu(a->name_offset) + 8,
-				(u8 *)a + le16_to_cpu(a->name_offset),
-				a->name_length * sizeof(__le16));
-
-		a->name_offset = cpu_to_le16(le16_to_cpu(a->name_offset) + 8);
-
-		a->data.non_resident.mapping_pairs_offset =
-			cpu_to_le16(le16_to_cpu(a->data.non_resident.mapping_pairs_offset) + 8);
+		ntfs_attr_set_sparse_layout(a, true);
 	}
 
 	/* Attribute no longer sparse. */
@@ -3702,15 +3723,7 @@
 		a->flags &= ~ATTR_IS_SPARSE;
 		a->data.non_resident.compression_unit = 0;
 
-		memmove((u8 *)a + le16_to_cpu(a->name_offset) - 8,
-				(u8 *)a + le16_to_cpu(a->name_offset),
-				a->name_length * sizeof(__le16));
-
-		if (le16_to_cpu(a->name_offset) >= 8)
-			a->name_offset = cpu_to_le16(le16_to_cpu(a->name_offset) - 8);
-
-		a->data.non_resident.mapping_pairs_offset =
-			cpu_to_le16(le16_to_cpu(a->data.non_resident.mapping_pairs_offset) - 8);
+		ntfs_attr_set_sparse_layout(a, false);
 	}
 
 	/* Update compressed size if required. */
-- 
2.51.0
