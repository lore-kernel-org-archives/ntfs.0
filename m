Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959162;
	b=1ntmA8A/OTLBTzu8VDTbpaozsKUnUpur1qmyHFL67kQgcs60vuRTS6vLk2s6488FVf4G
	 Sukm4A1tYdS25vNOeY77dnM/1QjJdKKLs2daugu6old3QTk7CUYjH7gCEKtiJt/nOqvso
	 jaVk0jjSMA8J9UdCaKHaz/TKBXfdaTfWsJ+WGD5Z9pA2SX0whxHBokb42MAXRME1+Qoi6
	 o9cDhfN4oS0Jwz6X3i7rEA59ytkEYde263IF7c94JY2Rsnom+F01u4qo8t57JkWRnFRyw
	 2S2xxY7Znbtnpqtwl8T03OdDwno9T3jTrtN51pjmo8yE+/mfsjm1ZdWSdUG0skr7FWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dMFjQKhi6dxal52RHmKX3udFgPCc62hgPVuivoBe1CI=;
	b=wHC9jkWNsc1KpmbqdgX7Z4rI+ucI2jqyxF3TxjXMyj4n3JhXue0U5nInKKRGcGUEJm5d
	 8t7J3yRH9PDOk8Ng5XArmIM+AH3zDNI/ncfN6IFL+eV/KE4g1DP+3VCEvEVgkbPCW9uKb
	 pG2j7QUrCxDp/UWllXf5eQSWzYOxVLxXLo6XbNAUA1zdaHaBKXZld8kAbmT7FuN5b1tWi
	 4LusM1WVX8n8gtbgo+/XYJvfkxZ8wee2zHkF07MACN9M6FAIh7k/oJBD8UV8e4PNVQt9x
	 yPdIMXdQ6TP2S22qW6pID95B/VGHNSFtmmmWn1RpMLhwtN/dJXXgUlDElg8rqd57B0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj4R9JH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE938606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj4R9JH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85981F000D9;
	Tue, 22 Dec 2026 17:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959162;
	bh=dMFjQKhi6dxal52RHmKX3udFgPCc62hgPVuivoBe1CI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sj4R9JH7MY3rSQAeXMmXsIl7gUYAuXmbG57kPQiFVqLwaB92rWLYTd9lgoaBI++7d
	 tSatPR18QrqFkNr+MUjzBWTxD9KgHY6LpjzwqePop7vLDbvgny5/cISp27j2wHbDCw
	 3YIALx1i6lox1r7HIGPaSBVqsudbD1TgG9Qpt4lVACv3EtY856O3UqqUArwtLC3dQb
	 Uncw5WyDt5yoivk2IC3uTwahBKjbuA659B2S7B1vhpMUdkDJ9Sqmqo5Sog5Vd1MCDA
	 Jfhdr0J7hUjDVovxWOqF2GNUDUrInTwJKSN3ao2HTMl0CLeUEUZyT2xGnCFXC8k7W6
	 xDbPtquTt+bQA==
Message-ID: <sashiko-outbox-284674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/16] ntfs: do not write uninitialized pages after a
 short copy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-12-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
 <20261222-b4-ntfs-compress-fix-v8-12-5d8186590318@proton.me>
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
Date: Tue, 22 Dec 2026 17:06:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] ntfs: bdev page cache incoherency in
  ntfs_attr_write_conversion()
- [Medium] ntfs: extra sync bio under locks in
  __ntfs_attr_make_non_resident()
--

commit c2fbf569dae14f3e47167137fb2647c10c40c5fd
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not write uninitialized pages after a short copy

This commit retries compressed writes in ntfs_compress_write() after a
short copy by reading the compression block pages instead of writing
uninitialized pages.  It also makes __ntfs_attr_make_non_resident() write
converted resident data synchronously for compressed files so folio 0 is
not left dirty.

Link: https://github.com/xerrni/linux-ntfs

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index d8c42a26f5393..d29bef4786292 100644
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
Can routing compressed files through ntfs_attr_write_conversion() return
stale block-device page cache data when folio 0 is re-read?

ntfs_attr_write_conversion() writes the resident data directly to the
block device via submit_bio_wait() without invalidating or updating
sb->s_bdev->bd_mapping.  However, ntfs_read_folio() reads non-resident
compressed files via ntfs_read_compressed_block(), which calls
read_mapping_page(sb->s_bdev->bd_mapping, ...).

If ntfs_compress_write() hits a short copy, calls
folio_clear_uptodate(folio), and retries with read_mapping_folio(),
read_mapping_page() returns a stale cached bdev page whenever the newly
allocated cluster is still cached from an earlier compressed file.

This silently corrupts the converted file's data and can expose stale
contents of another user's deleted file.  Invalidating the written range
in sb->s_bdev->bd_mapping would keep the page cache coherent with the
direct bio write.

[Severity: Medium]
Does setting sync for NInoCompressed(ni) add an unnecessary synchronous
disk write under locks whenever a compressed file grows past resident
size?

ntfs_file_write_iter() -> ntfs_expand_for_write() calls
__ntfs_attr_make_non_resident(), which now blocks in submit_bio_wait()
while holding inode_lock, filemap_invalidate_lock, base_ni->mrec_lock,
folio_lock, and ni->runlist.lock.

Immediately afterward, ntfs_compress_write() -> ntfs_write_cb() allocates
new clusters for compression block 0, writes the compressed block
synchronously, and frees the clusters just written during conversion.

Workloads creating or appending to many small compressed files therefore
pay two synchronous write round-trips per file and stall concurrent
readers or metadata operations on those locks during the first bio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v8-0-5d8186590318@proton.me?part=3D12
