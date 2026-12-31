Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738820;
	b=BEz5CeCV/gwEw37bPuQWhw66x4QdLIQ43yU851Ws4AGYZpv3gKgCGE20CZXm8UKGNbeO
	 BOZ+MglDPGbQguoWUktUPDTZh/iKyoUnkV4dJHvWq8e9yIGleHvZhmgGnJmQSGpcKBzLS
	 4GlNsUS1pRXQhBpHww3al1ic8q5KZY2HQGOkiEIcO54uTOiAcOcSm1uM1tORwgzOjZu0R
	 RhsPo03fMhPg/n9RUx+qHEU95lAw9tkrWQzDiQuXk+cYazSxRnjMdlPMZ1f78beBtrQO9
	 SFxnvByDHAEa7W9qd12y0O+nS02VbHo39R2w3Kfz9Mel2aMntJF9gntknrA4yesdoLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4GXHlD9bGtQrPqacRhNCvbcJJX4wyL0KG1VIRn5EmzY=;
	b=J7zHrxAYHAxbp6qzLFmOYkFbHhW4Lt7yyzgLE3zfVVjf1fUSeLAVPP664knoaGTgh9Ip
	 VIn15zSyhYDFJ2zBT+UWHrXGSwztFgwkxbWRad17cljwkR/b+V80TtcYp17I/prbWCPP3
	 WgxvHQoxf3ZpVxvmmf/iY+bw3W2tju1Tj2JHEMCYxtQwj1U8hC2Zu32MWGtH1n1F+7B+N
	 Fy98DnA/OcZng+Fc0uW3IBMpCidoNW3CARgYypf5euxjN86QSOTDYtDXyvWE37o9+3jP8
	 X6GHh/fTkvbla6uEMWA8AILCc7j8VdWdbje0IO0eAtt1/rZgTdb5aHNCZ4So7DlR8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bL30Pe/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A59606A683
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 17:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL30Pe/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DA6A1F000CA;
	Thu, 31 Dec 2026 17:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738820;
	bh=4GXHlD9bGtQrPqacRhNCvbcJJX4wyL0KG1VIRn5EmzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bL30Pe/x9mgLi25f+J0ArTZ8QJxGY80czZInRrUlmPs/mp5rGBi2VZ2dNNnUrYU68
	 1mgOWWlfU/Xa/3BDKqHrIAtzRoc88E4O+2jWbm99A3n2qqbx0tK7F4l12XWewtxRdo
	 UI2Wodt613pPcQjias7tRzFMTuE1s8WRQC/aTXH1pNi2vvKeVj7k0t2VAulRr+agjo
	 bNhzPxtoIX48petmgyH0S7xQhnThK3NFAUSR5SkGrqs1xRqQMF2uCXvUaF4ZzkbKdR
	 2zYE3IJrA7/a7qGTnG1c2ZyRFk7VR+RReNMriXW97zEn8oGr9nm9NqWf4XP6GHlkST
	 bEMI+UItNVc7A==
Message-ID: <sashiko-outbox-294140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/16] ntfs: do not write uninitialized pages after a
 short copy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-12-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-12-42fb848c3f49@proton.me>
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
Date: Thu, 31 Dec 2026 17:40:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] ntfs: bdev page cache incoherency in
  ntfs_attr_write_conversion()
- [Medium] ntfs: redundant sync bio under locks in
  __ntfs_attr_make_non_resident()
--

commit 29edc839b0fa56c227f7347b05dc4b35a6132e38
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not write uninitialized pages after a short copy

This commit retries full compression block writes in ntfs_compress_write()
after a short copy by reading the block's pages first, and writes resident
compressed data synchronously in __ntfs_attr_make_non_resident() before
converting the attribute.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index baaa5fcc7d36e..c9cdc2951e39a 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2064,8 +2064,10 @@ static int __ntfs_attr_make_non_resident(struct nt=
fs_inode *ni, const u32 data_s
>  		base_ni =3D ni;
>  	else
>  		base_ni =3D ni->ext.base_ntfs_ino;
> -	sync =3D NInoAttr(ni) && (!vi->i_nlink || !VFS_I(base_ni)->i_nlink) &&
> -		!ntfs_inode_is_named_stream(ni);
> +	/* ntfs_compress_write() writes its pages itself: leave none dirty. */
> +	sync =3D NInoCompressed(ni) ||
> +		(NInoAttr(ni) && (!vi->i_nlink || !VFS_I(base_ni)->i_nlink) &&
> +		 !ntfs_inode_is_named_stream(ni));
>  	m =3D map_mft_record(base_ni);
>  	if (IS_ERR(m)) {
>  		err =3D PTR_ERR(m);

[Severity: Critical]
Can writing the converted clusters through ntfs_attr_write_conversion() lea=
ve
stale pages in sb->s_bdev->bd_mapping?

ntfs_attr_write_conversion() writes directly to vol->sb->s_bdev without
invalidating sb->s_bdev->bd_mapping, and folio 0 is now left clean.  If
ntfs_compress_write() hits a short copy with copied > 0, it clears
PG_uptodate on folio 0 and reloads via ntfs_read_compressed_block().

Because ntfs_read_compressed_block() reads through
read_mapping_page(sb->s_bdev->bd_mapping, ...), any cached uptodate page for
the newly allocated clusters (such as from a previously read and deleted
compressed file) is returned instead of the converted resident data.

That silently corrupts the file and can expose another user's deleted data =
on
disk.  Invalidating the written range in sb->s_bdev->bd_mapping (as well as
in ntfs_cb_write_runs(), which also uses direct bios) would avoid returning
stale bdev pages.

[Severity: Medium]
Does setting sync for all compressed inodes add a redundant synchronous wri=
te
under mrec_lock and ni->runlist.lock?

On a growing write, ntfs_file_write_iter() -> ntfs_expand_for_write() runs
ntfs_attr_write_conversion() while holding inode_lock,
filemap_invalidate_lock, base_ni->mrec_lock, folio_lock, and ni->runlist.lo=
ck.
That stalls concurrent metadata operations for the submit_bio_wait() round-=
trip.

Immediately afterward, ntfs_compress_write() -> ntfs_write_cb() allocates
fresh clusters for compression block 0, writes them synchronously a second
time via ntfs_cb_write_runs(), and frees the clusters just written during
conversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ntfs-co=
mpress-fix-v9-0-42fb848c3f49@proton.me?part=3D12
