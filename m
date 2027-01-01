Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791878;
	b=lC5MEvxFEcwmmWmEZxOVWwVv01TZM/jvLNLbuoKUXuKAh0Ouzq25OGxFsbFLyGqT1yXN
	 isltcbyXMPNjcZ/O62JX7sgnXrcPj5/g8Q/QsNib+6vpoEO1jxjDiEtck96KyGwEa/pZ9
	 ZRDhsFlvnmWG6KoxzhcirDWBtCA0AXgl63y1Sy092BKEHNagiioNUPAJlWzYCyXmhn77k
	 P/YqVPfMcXjV/h90799I0jy5LymfpIro4Ui786qfmDq4kpT4NiTwzBSKg9z+1PvFA6C7Q
	 BM1VFF9EyYC9Fxz8d2l+vpAOghMXSg+qPfCpiOsApk9CsPo4tA90JTHBAUMnP4QnVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oyFszyGuYcD6iHdRW8gf61w7e4VO/WmVMggXPyCogZ4=;
	b=XWVvFlyrUKU7LhbMhN2d2QzV07vVwYAy5ZJDdqPP9T875Hn5/PzxnF2Ztz9SQ+2YEc9f
	 rqkrT7OUlgt9grxQ0jOe4b9HlCvqdvmENSisJjpDHbFUZVi7dsRIwcx3Bg15avAGgJldh
	 PkqeTCP28RoPrFd4lAA/ZoPXrGq5S275k0XfVA/1OKsNs17cKZwSuOlEiYibeudTGLahF
	 Y1Ct6T6RTLewiRZCyKPYGEK1sgNh1yxs+QAv7WLD1D6D3VJl5RsKGBLo3OLJY4o+kPNKp
	 U+Voa70iMpKAsH3AnFDj6T53iPI9a7rI5LaaC2DTp0Ce547xPn+30nHt9Vh14kGeZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihCnbpt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A35E606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 08:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihCnbpt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620F51F000CA;
	Fri,  1 Jan 2027 08:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791878;
	bh=oyFszyGuYcD6iHdRW8gf61w7e4VO/WmVMggXPyCogZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ihCnbpt89L1VjNJayiMI5xT9vlopU15L7EpEbnc2jv0a6cAyTonJc0uBr5MQSysJ6
	 5fAzRV2PP9rzLCthJQEd2bOYS5QZOSfDaJ+SNwILpgRw65N/Jt5+Kdor9CyUQpaIGt
	 nNzmB7geD/0ZUG2rGd4dKDFr1+jsEj3roBmrfOtcmnqMPNAX797txDBO+mbMjN1Yka
	 ULfRclJYDkD8kzyyIgBz/8C5GwisHFdOar57Qp0bOtTh+xgo1wcAPN8c+QbhV9glmG
	 RTEbL2C5eS0QXU4fYxTOjmxSjtzeJnGS+G9DI8XLJGUw0b4zzAdxjy+oL7oB9w+pRe
	 WRoEzxvM7nJ7A==
Message-ID: <sashiko-outbox-294575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: read the allocated size under size_lock in the
 writeback mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101080821.1084959-1-zenghongling@kylinos.cn>
References: <20270101080821.1084959-1-zenghongling@kylinos.cn>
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
Date: Fri, 01 Jan 2027 08:24:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: size_lock in ntfs_writeback_range() does not serialize
  allocated_size
--

commit 1953f9f30897b8f1988db4ff31bf15d27a6725c4
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read the allocated size under size_lock in the writeback mapping

This commit wraps the ni->allocated_size read in ntfs_writeback_range()
with ni->size_lock and floors the resulting mapping length at one
cluster.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 5a1a51e1c795a..e94cfdf905d54 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -858,14 +858,25 @@ DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntf=
s_dio_iomap_begin,
>  static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
>  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
> +	struct ntfs_inode *ni =3D NTFS_I(wpc->inode);
> +
>  	if (offset < wpc->iomap.offset ||
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length) {
> +		unsigned long flags;
> +		loff_t length;
>  		int error;
> =20
> -		error =3D __ntfs_write_iomap_begin(wpc->inode, offset,
> -				NTFS_I(wpc->inode)->allocated_size - offset,
> -				IOMAP_WRITE, &wpc->iomap,
> -				NTFS_IOMAP_FLAGS_WRITEBACK);
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		length =3D ni->allocated_size - offset;
> +		read_unlock_irqrestore(&ni->size_lock, flags);

[Severity: Medium]
Does taking ni->size_lock here actually prevent torn 64-bit loads of
ni->allocated_size on 32-bit SMP?

The forward writers of ni->allocated_size do not hold ni->size_lock.
ntfs_non_resident_attr_expand() updates it without the lock (even though
its rollback path takes it), and ntfs_non_resident_attr_shrink() and
ntfs_trim_prealloc() omit it as well.

Because ntfs_writeback_range() holds none of inode_lock, mrec_lock, or
ni->runlist.lock, the read lock provides no mutual exclusion against those
writers.  The one-cluster floor avoids the negative-length failure, but
torn 64-bit loads and data races on ni->allocated_size remain unfixed.

Updating those writers to take write_lock_irqsave(&ni->size_lock, flags)
would make the lock actually serialize ni->allocated_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101080821.1084=
959-1-zenghongling@kylinos.cn?part=3D1
