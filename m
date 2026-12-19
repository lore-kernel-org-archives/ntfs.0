Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697148;
	b=2BYOx/UvUU23NZG4YEBa+vZNDNbWzlcST8BgAVSvAepmom4+Uy1eL/ysPQ8aygCVAHeE
	 qyxORao+DoHgTgaInkrac/46c61e7FKL/Ed79iFfRmd6i1Icex6aE5ha48ww3WYVYpAQg
	 MGHLpNfvz1i8wuir//5L914ogr1bbeN+Ie79NajpeZ91qfMIVPRYWXkB+SSgAB11mcEM8
	 b4BzKk/j8drbDWII7IfnO6eFwNJhVFOF4ycQu+zj22IqIlK7FJVEPnzcDlLbjz43FsT55
	 i5M88j2FD+v0pXdhrGHygvOZPoMCXS5srn4/U5eIBRsSujrJhEIrQpDVcueHDULmw6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697148;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=wJBlo5r5gJiBoJ6ODiF0b1wBZDiduq5ZOUACIHLto6U=;
	b=DY8RLUF7gsVQCiU7eub0XPYrpetzCgGfdLrucBLPt3nOf3dMEcUeU4LFFARGGpn+/um8
	 KR7TcMaYfRkIipIR0Fj301jd5sDHGXwrQWQBNSKvye9vHj9dOFo2CinQSkz7dgEZ/nHII
	 H+m/HKrmwhpoKy2tFsMtspt1fQYgQwLPOHp1Vw2vY9WKmGRur7E++bG+dbOFgGlLbD5sS
	 5GlwwC27v5mK1ZSXDhM27MWpvpXEgPWVZv8G3c3Tz3uZ1O7kLZfmdaiZbfdJkbofCS4Rl
	 HbieXJV1v2J9XsfHlkEw1yHoC9jDxeThI9y0J2L2vfPkwJvn8kgJ3xgK9VICFOEBR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AJMIhIPJ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96F5606A32F
	for <ntfs@lists.linux.dev>; Sat, 19 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96F5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AJMIhIPJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=wJBlo5r5gJiBoJ6ODiF0b1wBZDiduq5ZOUACIHLto6U=;
	b=AJMIhIPJVEkyPrhkLSv+B7BUMDCVWzamTSI+dpDiPYeh7WMwEKBaJeiyMiHg9G
	PrX3Ms3PgmmNKRbE28I2VFDIcpyZ6ANL4Er/dOKF6FUXBkJ7g68zO8N/8th9xYlW
	7opuNjgsAENZlrhZz7RkQkRUBvhVhvx1//hf+LsBQUEb0=
Received: from [IPV6:2409:8950:db7d:1741:b3d9:1803:1b36:4f7d] (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAXaXNkriZrFZi+LQ--.1559S2;
	Sun, 20 Dec 2026 00:18:44 +0800 (CST)
Message-ID: <ee044861-0438-4532-87f5-388d1875ac60@163.com>
Date: Sun, 20 Dec 2026 00:18:43 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ntfs: strip directory set-id bits from named streams
To: Forest Huang <foresthhys@163.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
References: <20261218142114.154851-1-foresthhys@163.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261218142114.154851-1-foresthhys@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgAXaXNkriZrFZi+LQ--.1559S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr1xKFWkZr1kKr1ruF13CFg_yoW7Xr1xpF
	n7C3yfKrsayFykJa1kta4YgFyI9w1xC3y7Krs3Xa1xCrsYgF1FgFWIkr1xJry8trZ8Za1j
	qa1UX3srur4UXrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1nQbUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gUp82smrmU-WwAA3X



在 2026/12/18 22:21, Forest Huang 写道:
> ntfs: strip directory set-id bits from named streams
> 
> A named stream inode is synthesized from its base inode by
> replacing S_IFMT but retaining the rest of the mode.  Set-ID bits
> on a directory therefore become active set-user-ID or set-group-ID
> bits on the regular stream inode.  Writing the stream through the
> directory ioctl does not strip those bits, and executing the stream
> can assume the directory owner or group.
> 
> Sanitize directory-inert set-ID bits before exposing the stream as
> a regular file, and keep refresh and getattr paths consistent with
> the same mode conversion.
> 
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Signed-off-by: Forest Huang <foresthhys@163.com>
> 
> ---
> Environment:
> - Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> - Kernel: Linux 7.4.0-rc7, x86-64.
> - Compiler: GCC 14.2.0.
> 
> Testing:
> - Unpatched: an unprivileged user executed streams with euid 0 or egid 1001.
> - Patched: stream execution retained the caller's euid and egid.
> 
> Reproducer and logs:
> https://gist.github.com/ForestHYS/bef1f74e5fd3bdcbc8d6acc7550577e1
> 
> The patch was prepared with assistance from DeepSeek.
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 6a9f488e2..2c0c2e8b8 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -1398,11 +1398,12 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
>   	vi->i_generation = ni->seq_no = base_ni->seq_no;
>   
>   	/* Named data streams are regular files throughout initialization. */
> -	vi->i_mode = base_vi->i_mode & ~S_IFMT;
>   	if (ni->type == AT_DATA && ni->name_len) {
> -		vi->i_mode |= S_IFREG;
> +		vi->i_mode = ntfs_stream_mode_from_base(base_vi->i_mode);
>   		vi->i_flags = base_vi->i_flags;
> -	}
> +	} else {
> +		vi->i_mode = base_vi->i_mode & ~S_IFMT;
> +	}
>   
>   	m = map_mft_record(base_ni);
>   	if (IS_ERR(m)) {
> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index 70c589207..42f09e2ce 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c
> @@ -74,7 +74,7 @@ void ntfs_stream_inode_refresh(struct inode *vi)
>   	base_vi = VFS_I(ni->ext.base_ntfs_ino);
>   	vi->i_uid = base_vi->i_uid;
>   	vi->i_gid = base_vi->i_gid;
> -	vi->i_mode = (base_vi->i_mode & ~S_IFMT) | S_IFREG;
> +	vi->i_mode = ntfs_stream_mode_from_base(base_vi->i_mode);
>   	vi->i_flags = base_vi->i_flags;
>   	inode_set_mtime_to_ts(vi, inode_get_mtime(base_vi));
>   	inode_set_ctime_to_ts(vi, inode_get_ctime(base_vi));
> @@ -830,7 +830,7 @@ static int ntfs_stream_getattr(const struct mnt_idmap *idmap,
>   		stat->attributes |= STATX_ATTR_APPEND;
>   	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
>   			STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
> -	stat->mode = (stat->mode & ~S_IFMT) | S_IFREG;
> +	stat->mode = ntfs_stream_mode_from_base(base_vi->i_mode);
>   
>   	if (request_mask & STATX_DIOALIGN) {
>   		unsigned int align =
> diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
> index 76b6c9cca..fb28036e4 100644
> --- a/fs/ntfs/stream.h
> +++ b/fs/ntfs/stream.h
> @@ -14,6 +14,22 @@ struct ntfs_stream_path {
>   	unsigned int stream_len;
>   };
>   
> +/*
> + * Compute the VFS mode of a named-stream inode from its base inode mode.
> + *
> + * Named streams are regular files, but directory-inert set-ID bits on a
> + * non-regular base must not become active regular-file privilege bits. Only a
> + * regular-file base can contribute regular-file set-ID semantics.
> + */
> +static inline umode_t ntfs_stream_mode_from_base(umode_t base_mode)
> +{
> +	umode_t mode = (base_mode & ~S_IFMT) | S_IFREG;
> +
> +	if (!S_ISREG(base_mode))
> +		mode &= ~(S_ISUID | S_ISGID);
> +	return mode;

Hi Forest,
    Thanks for the patch.
    I tried it on ntfs-next with streams_interface=windows: the directory
case is gone.
    Both of sashiko's points hold, but I think one change covers them
better than two.  Keeping the set-ID bits of a non-regular base in
ntfs_stream_setattr_common(), as it suggests for the Medium, fixes the
relative chmod but not chown: chown adds ATTR_KILL_SUID for the
stream, so a 4777 directory still ends up at 777.  And the Low is
exploitable: with prog root:dev 0775, a dev member writes prog:payload,
root later runs "chmod 4755 prog", and the member runs prog:payload with
euid 0.
   What worked for me: a stream never carries the set-ID bits of its
base, and chmod and chown through a stream leave those bits alone:

	return (base_mode & ~(S_IFMT | S_ISUID | S_ISGID)) | S_IFREG;

plus dropping ATTR_KILL_SUID and ATTR_KILL_SGID in 
ntfs_stream_setattr_common()
and merging the permission bits into the base's mode under its i_rwsem.
    Could you check whether this makes sense to you?
    What do you think? Looking forward to your opinion.

Thanks，
Baolin.

> +}
> +
>   int ntfs_check_bad_windows_name(struct ntfs_volume *vol,
>   		const __le16 *name, unsigned int name_len);
>   int ntfs_check_stream_name(const __le16 *name, unsigned int name_len);

