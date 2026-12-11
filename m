Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995366;
	b=3WshJF/1nK5/7Oh4okxjl3rrBVaY/iXHp8C73cy23ia3ypUqiCyMUi3Wg7XWvJayH46Q
	 bZXQCf5viZm+U7LxDd5654lCy93wUB0Hui+wfnYlk4smuulQDxVydWqOB75o4BdPh4G4W
	 hcHCEcbIIluHmP1ZkR4++qii/4DwFv7R2xEDA2zDIauuwewbNJSjl/jmjfB5t0qn3Xmrt
	 bGGQ1aocT1XMJX09++G336TdGzacs2MK1E733A9aZKCsljzPYhoTTOtmEXd/MXqcOYHCs
	 uuG4n97PpWbcF0Zp7mrlZ7K4nQxOS//ykngzc8ld2UcGpalYVmAEoAojFgcCSOskChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UtcqnQdbv0L2qfQHVHyZvUgIODU1HTvM4+XKIOgk0Ic=;
	b=0+ygliNpihH68+g4QBDNqepC0kdwtzpSl4UDYQyshPrKacaN40hwNUanBSrIp8+nlYjA
	 LdbU3edEjCVkz57vL2U4XHUKrMN1T0a2CrQbQwVP6/HXme6JQISXV8PnvTcZPfzsp4xx6
	 rl2s7/FNZkION4SZO/bKqdzigmlPzwChD6ueHCcnMtFogi5vYJ4RtlVYG/oiBgJuNeA7U
	 C51RplbbIwVy+DVMeQY96k5hg4ykWzXB1ftMlrncIp+51SOoGmlWPUTCKuFZe/AeNCI/M
	 UM1V1fxsalwHBpkAILQbwhFMX9cBlZI7S5Cin9Qx1abArar5K9JOYd7/xAt4sfzvlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKry9CdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A38606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 13:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKry9CdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA5B1F0092B;
	Fri, 11 Dec 2026 13:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995365;
	bh=UtcqnQdbv0L2qfQHVHyZvUgIODU1HTvM4+XKIOgk0Ic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKry9CdWcW3AoX9QzD8B8Qq7TS2Aclvv4cb6D7oZfaeYm2+awiIEDX+zDM6d2iDwC
	 PnhfCOr/Al/N1uKgk4p69cXdqTMER0bSLSjda5pOLmJDqSecAI6bUysizhJKVY9M7x
	 lbZIWj/9HSVTjqF9yG4fe9vGAf4Mev+zHcx0Rtqhp2Haeg42bONO6Qu9ozqIh0I4Y6
	 jPf6v9OwdIl5s6Px3MKgJ9irHy5ruCR0qzmXUFMI+yDSBSfRAN3EkZspuy/o3pxE3u
	 tFwrlb4aRhJfYyxwp2BgTM2p3W2rodNr23RwJNmbM/D2eMuZVYDc+BaADoovok7HZz
	 Xz5DEWUDrFxmw==
Message-ID: <sashiko-outbox-263496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/18] ntfs: keep the allocation of a named stream on
 the stream inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-15-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-15-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 13:22:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: unconditional i_blocks overwrite in
  ntfs_non_resident_attr_shrink()
--

commit 3c2e054e88061fd3f5bbd4116da6e7fba5644072
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep the allocation of a named stream on the stream inode

This commit adds ntfs_attr_update_i_blocks() so that named stream inodes
update their own i_blocks rather than the base inode's i_blocks when the
attribute's runlist changes.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index d1e1c03d2f30a..0d6db57b38da8 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -4699,14 +4712,10 @@ static int ntfs_non_resident_attr_shrink(struct n=
tfs_inode *ni,
>  		/* Prepare to mapping pairs update. */
>  		ni->allocated_size =3D ntfs_cluster_to_bytes(vol, first_free_vcn);
> =20
> -		if (NInoSparse(ni) || NInoCompressed(ni)) {
> -			if (nr_freed_clusters) {
> -				ni->itype.compressed.size -=3D
> -					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
> -				VFS_I(base_ni)->i_blocks =3D ni->itype.compressed.size >> 9;
> -			}
> -		} else
> -			VFS_I(base_ni)->i_blocks =3D ni->allocated_size >> 9;
> +		if ((NInoSparse(ni) || NInoCompressed(ni)) && nr_freed_clusters)
> +			ni->itype.compressed.size -=3D
> +				ntfs_cluster_to_bytes(vol, nr_freed_clusters);
> +		ntfs_attr_update_i_blocks(ni, base_ni);
> =20
>  		/* Write mapping pairs for new runlist. */
>  		err =3D ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);

[Severity: Low]
Can calling ntfs_attr_update_i_blocks() unconditionally here overwrite
i_blocks with a stale ni->itype.compressed.size when nr_freed_clusters is
zero?

During buffered writeback of a sparse regular file, ntfs_attr_map_cluster()
takes the !update_mp path and increments i_blocks without updating
ni->itype.compressed.size.  Shrinking a sparse tail hole before the dirty
runlist is flushed then overwrites vi->i_blocks with the stale value.

Concurrent ntfs_getattr() reads inode->i_blocks without i_rwsem or
runlist.lock and can observe that reduced block count until
ntfs_attr_update_meta() runs, and an error in
ntfs_attr_update_mapping_pairs_locked() leaves i_blocks persistently stale.

Skipping ntfs_attr_update_i_blocks() for sparse or compressed attributes
when nr_freed_clusters is zero would preserve the prior guard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D15
