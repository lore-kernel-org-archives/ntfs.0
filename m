Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798747240;
	b=JfpMX3LBF+T5sEYatwdIs85/4O9DjKGRMPYrkhCApQMd+sVzs6InzUDfjED6JgcVqEdD
	 MBr7Zkp351hCu5RUC1I1WMLt7yiiXTab093jALccCpJE4XWVSraXiDQWGBcKkX1fSegyq
	 2QaNVmg0G/xUae7t6+ISSye4RRIULKJKEZlfbjtE5lXAyu1AnWbndpeI5amryZfmXu8uV
	 PqISYLKzSJYQQOGJssi91G2PkGv9/h3fKoWQwUu3REj457Bz3c3ZVGibs/8KTEXzamB+t
	 KQ5Z0P9fdzw6StZpK7l1lwQ0r5u5MBhpJ2ZEhycD3028I4jFW4/zF/ecoY7rfO3pgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6jkvJcgiSeumUTj+RfV+jPsLjZDBGAeigugRnlUr/Xc=;
	b=LRzjfaSNDYZB/J3951ghLgD14vmlUfFW50o1/eD7LIlk3yKNLF9sjiD4WWOprF5ym2oK
	 mkP0d3eQhoIodAQygK/Do0zwAB1i8aVN882KjX5/A+VMZ7o/HuEMRYTf+tHE7d47233Kl
	 34i8A62PCz8I9S7jz/ePm2y0bQU02osT0Q2GzRYBZJWbxAEyI/+6IPrWPJSMoBSQtqWom
	 rjgNEjX22rRQ0wsRshv7jbzVToX6SrlhjWT1nEtB/owByiRuLqMTy3UrUR85TGkhrNCQR
	 uoHwbSmSXLB4uccfSzBFjKoIBRTerq3dhnfElkB3wqoZWZ1fg2ChYUZSWqs+5cvAFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZavlQ6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD62606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 20:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZavlQ6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5DA1F000C4;
	Thu, 31 Dec 2026 20:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747240;
	bh=6jkvJcgiSeumUTj+RfV+jPsLjZDBGAeigugRnlUr/Xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HZavlQ6r/edFWAckK5XwIOHnJBuwzBKDbwGkAwxI8aKj+TrpCChgqMvHKe6GQWJZ6
	 ZCvVS5EpfUzOC6xYJMYadz+/TIEmridyi1twcD+VPmVjUoeVfKsnW59F7+AdwOAH3T
	 JkfK2YIWtGynUJ7wf5XL+ihtPVlzU14BWXla20GrL7zkUyf6eIWYs3NMS+dBEcb7S3
	 9Pb33vYik7Dce+r/AcJJIKGs2U4k9o6NsNrqqYNL93d7moT6/xaRTIzLV6NYPu7sbk
	 IleJfAOwr20xtQ09kqX8ReYGibx+JyAPt6V5DI+Nd6JYAch2LmKnI70o0C06EUmsg+
	 g9q2w/x2TwDpg==
Message-ID: <sashiko-outbox-294237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/9] ntfs: do not hold mrec_lock while readdir
 returns names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-5-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-5-03cc4734122a@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:00:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: 5x buffer limit in ntfs_readdir() amplifies work on
  long/UTF-8 names
--

commit c075cd64a02b63fc4d1df4ac9d945acd73a5aa6f
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not hold mrec_lock while readdir returns names

This commit changes ntfs_readdir() to copy directory index entries into a
temporary buffer under ndir->mrec_lock in ntfs_readdir_fill(), then release
the lock before looking up reparse-point d_types and calling dir_emit().

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 6106ca727215e..f4160989fda9f 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
[ ... ]
> @@ -1089,6 +1053,126 @@ static int ntfs_readdir(struct file *file, struct=
 dir_context *actor)
>  	return err;
>  }
> =20
> +static int ntfs_readdir(struct file *file, struct dir_context *actor)
> +{
[ ... ]
> +	/* Some callers call only once, so go on until @actor stops or the end.=
 */
> +	while (1) {
> +		/* Most entries take less than five times their struct dirent. */
> +		limit =3D size;
> +		if (sized)
> +			limit =3D min(5LL * actor->count + SZ_1K, size);
> +		err =3D ntfs_readdir_fill(file, actor, buf, limit, &used, first);
> +		first =3D false;

[Severity: Medium]
Can this fixed 5x multiplier on actor->count cause ntfs_readdir_fill() to
over-fetch and discard most buffered entries on long or multi-byte UTF-8
names?

The 5x heuristic fits short ASCII names, where struct ntfs_readdir_entry is
about 4x larger than struct linux_dirent64, but longer names and UTF-8
expansion reverse that ratio.

For 255-character 3-byte UTF-8 names (such as CJK), each ntfs_readdir_entry
is 600 bytes while filldir64() emits 792 bytes.  On an 8 KiB do_getdents()
pass, limit hits 32 KiB and ntfs_readdir_fill() buffers 54 entries, but
filldir64() only takes 10 and discards the other 44.

Each discarded entry then repeats index block reads, validation, collation,
copies, and MFT readahead on later passes, amplifying work by over 5x (and
nearly 2x even for 200-character ASCII names).

Tracking an estimated dirent byte budget from
next->key.file_name.file_name_length in ntfs_readdir_fill() when sized is
true would avoid buffering entries that cannot fit in actor->count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ntfs-metad=
ata-folio-nofs-v8-0-03cc4734122a@proton.me?part=3D5
