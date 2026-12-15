Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298871;
	b=ljh+367R4+87ZQpJrUWxSZ2+hcZMTkeLFegcIfP83hCl8tG1ANZa12JFUnq7WrcN7Y98
	 i5+fgMnlVfffdSGSxD3ueLthsTQNEzZcV45JAY5f2j2G+B6pPl71hWLZHxuSBu+omXN1y
	 GV554j2LijS5h19gzs7d3aBqQx2EujTx+ebLD1ow/ne+dtPxVJh3bIqg9sdV6UcqYTVj/
	 7vo0ZBY5o3zo8SYG5Jj2CHmn1wyqes22SSN+h3wzYZoYgEA/IMjIST6/qilpWgu312EjO
	 sdfV9trNj3dRdkS1Wuht869tGm+TNWlF/oN4JJ6IMIeFlQkfTvwtlpScH7bEOWZC8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nRMM+NUEe06nV+r3v7Nogg35ZFKuj8owe9u1pEODbSg=;
	b=lViGVt8yDci9pFiXRKL83HBz6mMpBxKpumbbZP2nKzXqAPW1odeg/tIMcw2JOyheocPy
	 0LX4OUABT8QE6efn+QosfDP1k6jkgPumRFcT05RRvj0H3reDs7gBV3Pf/RMagCc5jI3cd
	 o51/nmGdOEZt5CgM6EQpCof+hXX4G3S505ohZ6J6Czl5vQqPM2V0qn+Cwx0K8LF8k0x5M
	 ARJkB5TrgttfmfPOGbxPcklMmx8C/3BZlAucawToRp3ZOrP2xSOMZmHMd94kU8YPfWIgn
	 spITwUjtR0vh5ATx1P0Z3Tm/8VIio0eeXrqwhryLKqBhrsNJOK98KEKkb/VaO5To9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFFN3Swi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D60606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFFN3Swi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021E71F00936;
	Tue, 15 Dec 2026 01:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298871;
	bh=nRMM+NUEe06nV+r3v7Nogg35ZFKuj8owe9u1pEODbSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cFFN3SwifzLrf8g38NZIIEQRTZUz+vQ43rDkpaK81nbZLOAvGKUSM0wr+UfoCup1M
	 h08Kf79RlO6heBkmR0WKryl2uGxF/cyLBPFev441aWHZuXfZLFpfcSAFzNimLGye9O
	 p7w3tn+gIBGtqnHfWEiTx1nqDaDUS3NjGkQveesaCdvlu9wE8twjXv2BsHeUOB8onP
	 50Bp11aYz3rIBk8r+qj709Z+XCLxXK6YRsIDmtE5PInLubCgcVTfcF13X152NcZpuV
	 2agFuzu2FYcWVDxengXI6ZW32cERJSbwJmIWm3qQgt+LtJnMY6D0KqSsjw8ARkCU3I
	 x+wS91dnaMXbA==
Message-ID: <sashiko-outbox-269792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] ntfs: keep the old compression block until the
 new one is in place
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-7-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
 <20261215-b4-ntfs-compress-fix-v4-7-e1a889d07151@proton.me>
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
Date: Tue, 15 Dec 2026 01:41:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: unclamped hole length in ntfs_attr_replace_clusters()
  corrupts runlist
--

commit 62686e50328c3144022f3893fd9791754d32adc9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep the old compression block until the new one is in place

This commit adds ntfs_attr_replace_clusters() and
ntfs_rl_punch_hole_keep_dst() so ntfs_write_cb() replaces a compression
block's runs and updates the mapping pairs under a single hold of the
runlist lock before freeing the old clusters.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 607caca193a57..0e2290efd692e 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6064,6 +6064,104 @@ int ntfs_non_resident_attr_collapse_range(struct =
ntfs_inode *ni, s64 start_vcn,

[ ... ]

> +int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			       struct runlist_element *new_rl, bool *keep_new)
> +{

[ ... ]

> +	old_rl =3D ni->runlist.rl;
> +	old_count =3D ni->runlist.count;
> +	if (!old_rl || !ntfs_rl_find_vcn_nolock(old_rl, vcn)) {
> +		err =3D -EIO;
> +		goto unlock;
> +	}
> +
> +	rl =3D ntfs_rl_punch_hole_keep_dst(old_rl, (int)old_count, vcn, len,
> +					 &punch_rl, &new_count);
> +	if (IS_ERR(rl)) {
> +		err =3D PTR_ERR(rl);
> +		goto unlock;
> +	}
> +	ni->runlist.rl =3D rl;
> +	ni->runlist.count =3D new_count;
> +
> +	if (new_rl) {
> +		rl =3D ntfs_runlists_merge_keep_src(&ni->runlist, new_rl, 0,
> +						  &new_count);

[Severity: High]
Can passing len unclamped and ni->runlist.count as dst_cnt to
ntfs_rl_punch_hole_keep_dst() corrupt the runlist and lead to a slab
out-of-bounds read?

ntfs_rl_punch_hole_keep_dst() clamps end_vcn to the end of dst_rl, but still
writes the unclamped len into the replacement hole:

fs/ntfs/runlist.c:ntfs_rl_punch_hole_keep_dst() {
	...
	end_vcn =3D min(start_vcn + len - 1,
		      dst_rl[dst_cnt - 2].vcn + dst_rl[dst_cnt - 2].length - 1);
	...
	hole_rl[0].vcn =3D start_vcn;
	hole_rl[0].length =3D (s64)len;
	hole_rl[0].lcn =3D LCN_HOLE;
	...
}

When vcn + len exceeds the attribute's allocated clusters, this creates a
hole extending past the LCN_ENOENT terminator.  An unprivileged user can
reach this by calling fallocate(FALLOC_FL_KEEP_SIZE) for one 4 KiB cluster
on an empty file and setting FILE_ATTR_COMPRESSED via system.ntfs_attrib.

That leaves allocated_size at 1 cluster while block_clusters is 16.  On a
4 KiB compressible write, ntfs_runlists_merge_keep_src() -> ntfs_rl_insert()
computes a zero-length trailing LCN_HOLE against the terminator at vcn 1.

A second 4 KiB write at offset 4096 then causes
ntfs_non_resident_attr_expand() to stop scanning at that zero-length hole
and reallocate ni->runlist.rl smaller than ni->runlist.count.  The next
ntfs_attr_replace_clusters() reads out of bounds at dst_rl[dst_cnt - 1].

Depending on the compressed length, ntfs_rl_insert() can also produce a
negative trailing hole length causing -EINVAL, or ntfs_rl_replace() can
advance LCN_ENOENT past allocated_size and write inconsistent highest_vcn
and compressed_size metadata to disk.

Should ntfs_rl_punch_hole_keep_dst() set hole_rl[0].length to
end_vcn - start_vcn + 1 (and ntfs_attr_replace_clusters() clamp len)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-co=
mpress-fix-v4-0-e1a889d07151@proton.me?part=3D7
