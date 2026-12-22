Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946093;
	b=zQtfwsyVnsbUo4pTXzV5jN2mdA+ymg/WlcINI5PVoxfu6+So3n4QSaa8pAc9qPfmIsSz
	 Kw8nnT3w9G8oFqXwD9vZY/y/lVmGtIixLo43ySBZ0UeXUzCmXQLOwFu3iazM/a00XUT/n
	 aBGhYEtrekr7IXgbAnY/pTLCdmPQTeBzDkIIsUIDna2EMJWSJqgneR4RhVxv2prgBxOvv
	 SaUmxKnvwa8xeX7nIR5xnuwb9Jy1M15HheORPzbIXJnlmY7UdtETg04q1+kN2r3BoPINl
	 LH2pZgswcDGDnHLbDq2Kl/Iz23bjx1Sbk56kxL7AFQ+bWf6qQkEW0l4IGfv0Uua9fhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ITU2YaiWfjbh+har/zHeUChmmz4Di7xnlb9sW3pJm/A=;
	b=pxOv12JkwHeTBYsui+lcbKAeFTPuBMS2+TeJExO4cT9ROi3jgL7nRy8tHiQ4JUlLuPae
	 LinIr4U8aGo9DOPAOEIp4IlP4kP6BBV/PUTVxPsmsQvoYhr0GsMALgGjGYUDHOilkZyro
	 qisRFPJdUhAu6we1aPcCYfL1aAe5mltv310sezRJq96/YuqUkXE4TZEVYWeit6ro6rVG2
	 LCCt7HJ/TBxmsQ2HKvooETNczXqhBXWpisGZBfYj1V/si5g/kowIR+dbc51vej9sz5r6v
	 gxLhO3ViOWiMIdnvuyszmI4WLhNGdNqKXbfNRFfPgFwGtzslqchAsuG7Ldq9yi7DD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXk7Sryy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F28606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXk7Sryy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52A01F000D9;
	Tue, 22 Dec 2026 13:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946093;
	bh=ITU2YaiWfjbh+har/zHeUChmmz4Di7xnlb9sW3pJm/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LXk7Sryydy37MrWP75+TPrPssN5vscVhO5mUiwZPhRRc634SZYFkKjVPFB3CjuvvB
	 dvyCtslBXXR2FnrikzLct7BJq5Qk+x1EaRr0+FLyQd2nprVEYBJcRHzTD2/g3FMGiI
	 sQab3ggWR8bTF59wsSAYV5ZdoVwQO65KScX7rDJNaaVPicNp22lekB0jqrRL2zo7P7
	 vf7jC68Prh0UDlYsrfidoSF7ggDJDXR3Ev+MxA6Tb9FDi5CUmCG53+656zkUDWBZtX
	 apkElr7C9t6SGTBu0sInMZTv/w+Hu9GBTMWGpXrm3YXpqcFpV+LqENJgfaRdZceaJA
	 GUKWEZoBHsDog==
Message-ID: <sashiko-outbox-284391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/14] ntfs: keep the old compression block until the
 new one is in place
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-9-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-9-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:28:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: missing range check in ntfs_attr_replace_clusters()
  causes OOB read
- [Medium] ntfs: redundant full-runlist kvmemdup() in
  ntfs_attr_replace_clusters()
--

commit fedac156c04a7e419100ed979879e35a20b74100
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep the old compression block until the new one is in place

This commit adds ntfs_attr_replace_clusters() to replace a compression
block's clusters under a single hold of the runlist lock, updating the
mapping pairs before freeing the old clusters and restoring them on
error.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 3ba1b9f87e870..d6523785399ac 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6036,6 +6036,103 @@ int ntfs_non_resident_attr_collapse_range(struct =
ntfs_inode *ni, s64 start_vcn,
[ ... ]
> +int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			       struct runlist_element *new_rl)
> +{
[ ... ]
> +	old_rl =3D ni->runlist.rl;
> +	old_count =3D ni->runlist.count;
> +
> +	/* Punch the hole into a copy, which this frees, to keep the old one. */
> +	copy =3D kvmemdup(old_rl, old_count * sizeof(*copy), GFP_NOFS);
> +	if (!copy) {
> +		err =3D -ENOMEM;
> +		goto unlock;
> +	}

[Severity: Medium]
As reported by Hyunchul Lee on v1 [1], can ntfs_rl_punch_hole() leave
dst_rl to the caller instead of duplicating old_rl with kvmemdup() here?

ntfs_rl_punch_hole() never modifies dst_rl in place and only calls
kvfree(dst_rl) before returning.

Because ntfs_write_cb() calls ntfs_attr_replace_clusters() for every
non-zero compression block, this adds a full-runlist allocation, copy, and
free under ni->runlist.lock and base_ni->mrec_lock on every block, raising
peak runlist memory from 2x to 3x and adding an extra -ENOMEM path.

> +	rl =3D ntfs_rl_punch_hole(copy, old_count, vcn, len, &punch_rl, &new_co=
unt);

[Severity: Medium]
Should ntfs_attr_replace_clusters() verify that [vcn, vcn + len) lies
within old_rl before calling ntfs_rl_punch_hole()?

ntfs_rl_punch_hole() clamps end_vcn to the end of dst_rl, but still writes
the unclamped len into the new hole element:

fs/ntfs/runlist.c:ntfs_rl_punch_hole() {
    ...
	end_vcn =3D min(start_vcn + len - 1,
		      dst_rl[dst_cnt - 2].vcn + dst_rl[dst_cnt - 2].length - 1);
    ...
	hole_rl[0].vcn =3D start_vcn;
	hole_rl[0].length =3D (s64)len;
	hole_rl[0].lcn =3D LCN_HOLE;
    ...
}

On a crafted compressed attribute with block-aligned allocated_size,
highest_vcn =3D=3D 0, and a 1-cluster runlist, ntfs_attr_map_whole_runlist()
accepts the runlist.  Overwriting the block with a 1-cluster compressed
run then lets ntfs_rl_insert() leave a zero-length hole before LCN_ENOENT.

A following extending write hits ntfs_attr_expand_locked(), which stops at
that zero-length hole, reallocates ni->runlist.rl smaller than
ni->runlist.count, and increments ni->runlist.count.  The next
ntfs_attr_replace_clusters() call then reads out-of-bounds in kvmemdup().

Checking old_count >=3D 2, len > 0, and vcn + len <=3D old_rl[old_count -
1].vcn here, and using end_vcn - start_vcn + 1 in ntfs_rl_punch_hole(),
would prevent the runlist corruption and out-of-bounds read.

[1] https://lore.kernel.org/r/axuPjhwroYAeYTBy@hyunchul-PC02

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D9
