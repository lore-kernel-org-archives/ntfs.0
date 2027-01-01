Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815447;
	b=nkBDPncZNCmMDzGmDpK2CqS/83lHRPl06+ClHQshV8RQfY0y55Cu7aSV5S7Lm/3pe1Jv
	 fLXo9srNe9776ZPoljGloJ2vTnkdbTR2VLlM1WcBbYKK/7wintkQuoYdSnQmvjfRHz/mb
	 1zHaPVn0bGN7JICjcuSbGqUwti/Ocf95wRZp4nnguznVmQj6GRMul26DH6hAyBZHlTeYe
	 w21I1/O18Y2Ty1HnONn4wWZ4gNB18FBigvHRyJavR7HTD0RfBdsr2RVDVkxxpbxgP9r10
	 hefT27CIso3Azhc5hBdQQR0o3RaG5BxEkirp/9hribNLtSXHwCJzMF2DUBxO/17bZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815447;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Pji3vPOfF0IaPXsmnJT9Ju3UCRG8lneW78WJZDfQudA=;
	b=d4hLwHD0HBcV6X9hjvL/VAMTUtYPpuw1dgswKmEe5F8t8HhUxiYNyfA+CDvbMe/nokyc
	 JmuZuhRpfv4x537N1/D9GEVgFvIauQmEa/i47yI84zwbG6jxYjbIGfb1C18gSKxFGN7h1
	 lPwn1nhFmaAb7OmwqW+WBI6YG/2ZQ8w1p/GLxQtSzNFzg10qYT5JS0N7UwSPH+jkuRDMd
	 C6h1ukagE7NwFVXgC6InswwVDYPbhM6IBOgmnbdi5ItnsYHybFaTBYscmq9PlYe50i5gc
	 zVEgXdzttDLT2RZWv6cYQFcMEjeBCBca8zICwPzUdlLnv5uY19s8hgeKv4EeTzV74eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NpYXgSlV;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F305606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 14:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F305606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NpYXgSlV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Pji3vPOfF0IaPXsmnJT9Ju3UCRG8lneW78WJZDfQudA=;
	b=NpYXgSlV8cAiPfBfOU+7+qSOsN0EewosYJgzL7abUgdxMq7KkX1Shay1NLcEix
	iDN6xne2Vfo13LQQc3ibwP91lDl0i7buwaC7D0V6ahFo7Fw86BnxHoZ53Wf3/3t+
	qx7cu2mNMpQqkIhqYwIwoqxH/SgLfLdtWjD7N2aj+XPGs=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnbxW7vjdrESV5TA--.17432S2;
	Fri, 01 Jan 2027 22:57:01 +0800 (CST)
Message-ID: <f9410958-427f-4ca9-af61-90d31bc17f45@163.com>
Date: Fri, 1 Jan 2027 22:56:59 +0800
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
Subject: Re: [PATCH] ntfs: fix recursive locking and self-deadlock in named
 stream paths
To: Yihuai Zhang <ptilopsis@cuc.edu.cn>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20270101123927.901984-1-ptilopsis@cuc.edu.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20270101123927.901984-1-ptilopsis@cuc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnbxW7vjdrESV5TA--.17432S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFW5CFW7KF1UXFWfuw4Uurg_yoW7CF4Upr
	W7C393Kr12yFy0g3s2vw4FvFy0kF1xGw4UKr1DAayIyws5Xr1FqFW0kF1kCF1rKrWrWw42
	qF45Xw1ruryDZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UwyCAUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6R2HUms3vr1p+gAA3t



在 2027/1/1 20:39, Yihuai Zhang 写道:
> NTFS allows named $DATA streams on both regular files and directories.
> When creating or unlinking a pathname named stream (mounted with
> streams_interface=windows), the VFS caller holds the parent directory's
> i_rwsem with subclass I_MUTEX_PARENT (&type->i_mutex_dir_key/1).
> 
> ntfs_create_named_stream() (and ntfs_remove_named_stream()) calls
> ntfs_stream_update_base_time(), which acquires base_vi->i_rwsem using
> inode_lock_nested(base_vi, I_MUTEX_PARENT). When base_vi is a
> subdirectory, it shares &type->i_mutex_dir_key and triggers a lockdep
> recursive locking warning on subclass I_MUTEX_PARENT:
> 
>    WARNING: possible recursive locking detected
>    syz.1.240/1213 is trying to acquire lock:
>    (&type->i_mutex_dir_key#9/1){+.+.}-{4:4}, at: ntfs_create_named_stream+0x986/0xcc0
>    but task is already holding lock:
>    (&type->i_mutex_dir_key#9/1){+.+.}-{4:4}, at: lookup_open+0x41d/0x1cc0
> 
> Furthermore, because . and .. are not rejected as base names in
> ntfs_stream_path_parse() and the root directory (FILE_root) contains a
> self-referential . entry in its $I30 index (while windows_names is off
> by default), opening .:stream with O_CREAT resolves base_vi == dir and
> deadlocks on dir->i_rwsem on the same thread. A crafted $I30 entry
> pointing back to dir_ino->mft_no has the same effect.
> 
> Updating ctime/mtime via inode_set_ctime_current() and marking the inode
> dirty via mark_inode_dirty() do not require base_vi->i_rwsem (and MFT
> writeback serializes on mrec_lock), while several callers of
> ntfs_stream_update_base_time() already hold stream or parent inode
> locks. Drop the unnecessary base_vi inode lock in
> ntfs_stream_update_base_time(), reject . and .. base names in
> ntfs_stream_path_parse(), and reject self-referential directory entries
> in ntfs_stream_lookup_inode_by_name().
> 
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
> ---
> Discovered with a customized syzkaller instance and tested on mainline
> 72b3a0e6557f (CONFIG_NTFS_FS=y, CONFIG_PROVE_LOCKING=y, KASAN) across
> subdirectory named-stream create/write/read/unlink, regular file named
> streams, and -EINVAL rejection of dot/dotdot base names with zero
> lockdep warnings or hangs. An LLM assistant was used to help minimize
> the standalone reproducer and draft the patch/changelog; all changes
> were manually reviewed and verified in QEMU/KVM. A standalone reproducer
> has been sent privately to the NTFS maintainers.
> 
>   fs/ntfs/named_stream.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index 8ad2fc37751e..2848734c1524 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c
> @@ -86,17 +86,14 @@ void ntfs_stream_inode_refresh(struct inode *vi)
>    * ntfs_stream_update_base_time() - Update base timestamps after a stream change
>    * @base_ni: base inode containing the stream attribute
>    *
> - * Update the base inode's mtime and ctime and mark it dirty. The helper takes
> - * the base inode lock.
> + * Update the base inode's mtime and ctime and mark it dirty.
>    */
>   void ntfs_stream_update_base_time(struct ntfs_inode *base_ni)
>   {
>   	struct inode *base_vi = VFS_I(base_ni);
>   
> -	inode_lock_nested(base_vi, I_MUTEX_PARENT);
>   	inode_set_mtime_to_ts(base_vi, inode_set_ctime_current(base_vi));
>   	mark_inode_dirty(base_vi);
> -	inode_unlock(base_vi);
>   }
>   
>   /*
> @@ -207,6 +204,10 @@ int ntfs_stream_path_parse(struct ntfs_volume *vol,
>   
>   	path->base_name = (const char *)qname->name;
>   	path->base_len = colon - qname->name;
> +	if ((path->base_len == 1 && path->base_name[0] == '.') ||
> +	    (path->base_len == 2 && path->base_name[0] == '.' &&
> +	     path->base_name[1] == '.'))
> +		return -EINVAL;
>   	path->stream_name = (const char *)colon + 1;
>   	path->stream_len = qname->name + qname->len - colon - 1;
>   	return 1;
> @@ -274,6 +275,8 @@ struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir_ino,
>   
>   	if (IS_ERR_MREF(mref))
>   		return ERR_PTR(MREF_ERR(mref));
> +	if (MREF(mref) == NTFS_I(dir_ino)->mft_no || MREF(mref) == FILE_root)
> +		return ERR_PTR(-EIO);
>   
>   	inode = ntfs_iget(vol->sb, MREF(mref));
>   	if (IS_ERR(inode))

Hi Yihuai,
    Both problems are already fixed on ntfs-next, by Namjae's "ntfs:
lock named streams and base inodes in rename order" (8f2594c03330,
merged today).  It takes the base's mrec_lock here instead of the
inode lock, which removes the lockdep warning, and open("d/.:s",
O_CREAT), open("d/..:s") and open(".:s") return -ENOENT at once on
8f2594c03330, so the self-deadlock is gone as well; I checked both,
with no lockdep warning.  The patch therefore no longer applies on
ntfs-next.
    The -EINVAL for "." and ".." is still worth having:
Windows refuses those two as stream bases as well, and today they fail
with -ENOENT from the lookup, which reads as a missing file.  The
check on the MFT reference is not needed,
ntfs_stream_lookup_inode_by_name() already returns an error when the
entry resolves to the directory itself.
    Could you send the check in ntfs_stream_path_parse() on its own, as 
a separate patch?

Thanks,
Baolin

