Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383442;
	b=vsm/CzHA8w3fwCFK5ttiN4t0sIccrSCH7l5Oa1xrKwKJTMTN4J4WGes7JHKd3z8aeUkB
	 G+OC3ml1tSD9XYnU5M0UgI4RNwajXxmHmIYS8aTQBicLHtki+nYBiAIPpNiNuNO0qTxvq
	 SglrUSBWrN9Y+WubYsZcDf6hm+TYbv6Tzf1aHpTbvViZ6NRCWkhdknFmNleIo0IoGb6Qo
	 U2VXo4iNcoWReXplleT4094QOnhzxlf0bdFn3MECndirDBCXu4yJlFA+kE2QlVcZZmDgC
	 vUD5J0SkVauNbcJC0tmmw61a+UYsHhBGIHVdR7r9BrY0DsFVsdkzbaq8ZXo7BgMftMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383442;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=e4FEFIo86gFkGIJ/Rt++Sy77+WWMcvoWm+Qt284jbqw=;
	b=1mKT5W/oenKlr8dvIW31Bm+dQNHS9+Fo0GOCe5qFTcbuxkLDlFXV2I1Xz5wfRF8tLegg
	 m+AX+Q0b6ZY4vrQGvvrud2v/oFQOgYu6kyhKlq8db6iHVcFexllkIoi1AACa/w2FlKpPu
	 9as4Dr0By7HYcPYVlO6Tfy/RW8VJcS6nLToC5oivfPAcFUs7WE9rTuOiZtiKoX9w/obfU
	 VTAUR/BcKwA6Ij8HTALHaEk55N/Fh8iOSMfxA7d2d8113zuQKH7nyUYq1bflcrzeIV+Sy
	 Iv5ncTRW/qp3CXFZ++meo3icJNNG6P1wdhz6X+xbdMixW/T/5LLNivN19+chsoNJWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lTvwWNXR;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A321606A31D
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 01:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A321606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lTvwWNXR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=e4FEFIo86gFkGIJ/Rt++Sy77+WWMcvoWm+Qt284jbqw=;
	b=lTvwWNXRkqtfDSkN4+lmWV0cYlYLI4T9QC35SkN1nBclrQAN2bob3TXOPmxxPe
	eSHIrwlxS43JVBKP303o1YJkZ5FMLd+g9PVZzkvSvgXiA812j0nlNkrvfZGbMKBt
	pngj6z0YtBrWp/muF7CuH2eePKXM9va0zSEzGOkIlp98E=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCHtaQA5SFr9gQgMA--.6003S2;
	Wed, 16 Dec 2026 09:10:26 +0800 (CST)
Message-ID: <13a81f99-d284-4b49-9b03-e0d1c7325ba4@163.com>
Date: Wed, 16 Dec 2026 09:10:23 +0800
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
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
To: Forest Huang <foresthhys@163.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Hongling Zeng
 <zenghongling@kylinos.cn>, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215162040.4109321-1-foresthhys@163.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgCHtaQA5SFr9gQgMA--.6003S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1DCrW5XFWxAr45KFy8Xwb_yoW5AF4rpF
	ZYyFn8Kw4UKr4Ik3Z29F4jvay09r1kC3yUGF98X34vy3WDX34fKr9agryjvwnrJryfWan8
	XF4UX3y7W3yYvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UTKZAUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QKcZ2sh5QIDkwAA3t



在 2026/12/16 00:20, Forest Huang 写道:
> ntfs: require ownership for system xattr changes
> 
> The VFS delegates permission checks for system.* xattrs to the
> filesystem.  The in-tree NTFS catch-all xattr handler accepts
> system.* attributes without checking ownership or capability, and
> clearing the NTFS read-only flag also sets POSIX write bits in the
> inode mode.  An unrelated user can therefore change a 0444 file to
> 0666 and modify it.
> 
> An earlier submission proposed the same ownership check for
> system.dos_attrib and system.ntfs_attrib*.  Those three attributes
> update the NTFS file attributes directly, but other system.* names
> still pass through the same unauthenticated handler. These names
> represent filesystem metadata and cannot be handled as unprivileged
> attribute writes.
> 
> Apply the authorization check in ntfs_setxattr() before interpreting
> any system.* name.  Reject the update with -EPERM unless
> inode_owner_or_capable(idmap, inode) succeeds, which permits the
> metadata owner or a caller with CAP_FOWNER.  The normal setattr path
> already performs this authorization.
> 
> Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@kylinos.cn/
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Forest Huang <foresthhys@163.com>
> 
> ---
> Environment:
> - Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> - Kernel: Linux 7.4.0-rc7, x86-64.
> - Compiler: GCC 14.2.0.
> 
> Testing:
> - Unpatched: uid 1000 changed a root-owned 0444 file to mode 0666.
> - Patched: the xattr write was rejected and the file stayed 0444.
> 
> Reproducer and logs:
> https://gist.github.com/ForestHYS/1bff3471e024ed20dcebd66dd2c40d55
> 
> The patch was prepared with assistance from DeepSeek.
> 
> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index 68397b2a4..ec4b4ae57 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -922,6 +922,15 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
>   	if (ntfs_is_reserved_lxattr(name) && !capable(CAP_SYS_ADMIN))
>   		return -EPERM;
>   
> +	/*
> +	 * VFS leaves authorization of system.* attributes to the filesystem.
> +	 * Changing system attributes can alter file flags and POSIX write
> +	 * permissions, so require metadata ownership or CAP_FOWNER.
> +	 */
> +	if (!strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) &&
> +	    !inode_owner_or_capable(idmap, inode))
> +		return -EPERM;
> +
>   	if (!strcmp(name, SYSTEM_DOS_ATTRIB)) {
>   		if (sizeof(u8) != size) {
>   			err = -EINVAL;

Looks good to me, thanks.
Tested on ntfs-next and with the patch:
as uid 1000 I could set and clear the read-only flag on a root-owned
file and then write into it.
With the patch both setxattr() calls fail with EPERM,and the owner and
root are not affected.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

