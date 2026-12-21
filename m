Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812490;
	b=USbqqSRZBCIRNe0GqFk4Rd/6UGoQf2+oalZyV3gC5hFUvS1Vq/c2A7/uoSob8jg/OzZy
	 zE61A1oAU5TpMpdH11IJbjKV7W6XWeRnWLfm0XPcF3qk5+NBpCmo2BEn7Jpx4GIVK039k
	 qr7/9Dnz3j1MMaambCXwW2DeieFPdMm+VPKZetLdr604YDTIOXITKaP6ywXhWSoe++drL
	 hxlUOw68Su8UoCktdEVVgvdbaUmQ+VPLclOuj2OAjA6/ZFjk3jhFYnm2LQwA/PkSOq8a8
	 XgSAq7EEqGhXXit0vcIyDMU+N+fiIsD728ciMUJ0CKXGxAejxI8mpR8rO4GOjz3UUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4FV56dWF4xsGB0Gb6h/ZuaRenEAdqkETmTNAlokgd0g=;
	b=zc/LMs7bo1PD6oEaEcjK5Y8FKdW4ljrrAjlZAOFzrKGYXZPLtHmAfNW6cbwN8espG1E8
	 URNsi1GqQh6WKjvl3b/vitNxHYucpy+i4eZ7mfVw2kPdGE1ZZzfM6E1ZYkr/39HtpBTKH
	 VJVkuNDhV8LZaxU22JDrrMolY9jF9L/PEXrmpOZGPm8Bx7iIGgBA+HrohQQcw5fF/m7QB
	 h93UKwjEG3vZTLOkY7M7/NzARDgUfmgwot3W7juJsaPjYSlk4PhkkV+tU6AZFh+O6Ytkq
	 eTecYr+24FndyY5GVBF5+YTzC6gZAR2cHnZez0HBDMEcVbdALgs2zklMzKw18OrIOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqKQkb3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF859606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqKQkb3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AAF1F000D9;
	Mon, 21 Dec 2026 00:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812490;
	bh=4FV56dWF4xsGB0Gb6h/ZuaRenEAdqkETmTNAlokgd0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FqKQkb3gthUILOKSYC6s4giKF4FJKlNKC48/s3x1Ry0zMiij4Fef5R2tewEh2/Rrd
	 4gBlJQxxrsOz9e1qSEHVPQ/2ZUClRc3cu9a2m0wZCLYM8LuH4GKKmEX35QBXd7FKur
	 QK0vQTb9WcFrxhuYttppCQutyUW1keCPMbdNHPA2jfbgMPd0RgeQBkWo38bvGoq268
	 CyLAfGvWPOxgOyp/FUeWk87lMHiks5pdBPHwSf6oC1C0c52fgABvQEWRWeuSK+IHJS
	 fhzQQk7MBwH2m7VSVC5c9lb+T5IGzKTv2DPtgy1m/p438bI78qAuCOJmjzyFUIyEO6
	 VVUithPv/q5ig==
Message-ID: <sashiko-outbox-280742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ntfs: keep attribute writes out of filesystem
 reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v2-2-ca82a275acf3@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v2-2-ca82a275acf3@proton.me>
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
Date: Mon, 21 Dec 2026 00:21:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: missing Fixes trailer for ntfs_inode_attr_pwrite()
  deadlock fix
--

commit 08917290e2f35031d88fddf80efdcffdc847e3e6
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> ntfs: keep attribute writes out of filesystem reclaim
>
> ntfs_inode_attr_pwrite() writes an attribute through its page cache and
> allocates the folios with the gfp mask of the mapping, which allows
> __GFP_FS. Most callers hold the mrec_lock of the inode that owns
> the attribute; __ntfs_create() and __ntfs_link(), for example, hold
> the directory's mrec_lock while ntfs_ie_add() writes an index block.
> Reclaim from such an allocation can evict an unused inode whose mft
> record is still dirty after a failed write and take that inode's
> mrec_lock inside reclaim. This is the same mrec_lock -> fs_reclaim ->
> mrec_lock cycle that "ntfs: keep metadata folio reads out of filesystem
> reclaim" removes for metadata reads.
>
> Run the whole write in a memalloc_nofs_save() scope.
>
> Reported-by: Baolin Liu <liubaolin12138@163.com>
> Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@16=
3.com/
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
This fixes a reclaim deadlock in ntfs_inode_attr_pwrite().  Should this
include:

  Fixes: af0db57d4293 ("ntfs: update inode operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v2-0-ca82a275acf3@proton.me?part=3D2
