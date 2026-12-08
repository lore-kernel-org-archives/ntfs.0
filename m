Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698807;
	b=1ePx3vy5QJlHBJHYWTZy64U4OEZLQ7Hpo9WQrwXSMOrp05aQu+vVLlXnG+seiWaYVQVT
	 CAQwU85sB88PPxLVfB9BanQWbvbE3DWZupAzTm6PGnW77MJzr2Ey1+iEsHtn34l1N9wD8
	 J0WrY4mPaXPNvaOlZnIYDV8RaI50HfoYVgwm/nemiyDR6B18n69adyWzRGWzlk/1IhXhh
	 BXWpvEA/I9m8LyHVpGfJsw7SB4sWeBQ2EAibvT7isFIPiwvaq+oYiih22iZahZlj8kvB+
	 IuUwGXSqHgVnlwuMiVo5UL6ssqL9BQxAl8zH++FzqHsQq7I5UHcYu3tv2hSrEcrqWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698807;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=omnPfN7IpxXOpQt67Mzm45v0ofQEl/tGuSY3fZb990c=;
	b=ZsyK0SSloAm08nl1vpEVK78VN4yuthkczmFtBBBBWYDD32e7G6juFmtvPzImLkaFuER+
	 p2u+up8hsSRGmtlrhFoHKkSkIjYFRCzXDmPKSAEL5P5naKipAigXDQ8RNKAD7K4UXLix2
	 rtAb82OvOpoqTewK//5KjdOcUlJgUqAIZ95RTnyvW+DjYmWaUWwhXAOT/oPGDVcV0oZNP
	 ODcCOzQjcMf28J1SjqpOkhyeCecNJj718MV11eR8ACWd1nY10ZKtr/ERz1BiNLAeJJKrX
	 LZYuh7WU3lJYQJvLhU3Vrt6teqBhmOMmO4UG00C1+ZwwNNOswKq3adsaZV8O5x+X+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="FZiB/6Gg";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1EE606A336
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 03:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1EE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FZiB/6Gg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=omnPfN7IpxXOpQt67Mzm45v0ofQEl/tGuSY3fZb990c=;
	b=FZiB/6Gg4L2E3hrErBtfL5kqJVgoOffS7BwI4d01BdI8ph0rziKSMdHe42Ksmy
	Yt/wMXPIybAf0xyIe3ykmeHKluapjFefia9WtYBeldk35ek79pXaVJHzJbA86wmo
	DWXrvlCHaR9KNCUuFM/usUlmfwC9+fidjK4t8U1uA1Q4w=
Received: from [IPV6:2409:8900:1a97:b353:363b:580:7b2f:1f6b] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB39UCmchdrg0StKg--.40212S2;
	Tue, 08 Dec 2026 10:59:52 +0800 (CST)
Message-ID: <f994094a-ea7c-432e-9d2b-154ec5348e0e@163.com>
Date: Tue, 8 Dec 2026 10:59:45 +0800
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
Subject: Re: [PATCH] ntfs: enforce the immutable flag on writes through open
 files
To: Shawn Shao <shawnq1@163.com>, linkinjeon@kernel.org, hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev
References: <20261207144346.4092768-1-shawnq1@163.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261207144346.4092768-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgB39UCmchdrg0StKg--.40212S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur43KFWUCw4DJw4DurW8Crg_yoWrtr4Upr
	Z8Kw1Yg39IqryUCF92gF1jqayF9an7ArWUCrykX3Zava4qkwn09F4xKw13AF18tr97Xr4Y
	vF4jk34DX3WjvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uj385UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6glnMmsXcql3cQAA3X

Hi Shawn,
    Thanks for the patch, this looks like the right fix to me and matches
    what ext4 does in both places.
    A few comments below, nothing major.
    One practical thing first: it doesn't apply on ntfs-next anymore.
There's now an IOCB_NOWAIT/DIRECT -EAGAIN check between 
generic_write_checks() and ntfs_file_modified(), so hunk 1 fails.
    Could you rebase it?

Thanks,
Baolin.

在 2026/12/7 22:43, Shawn Shao 写道:
> Hello,
> 
> The legacy NTFS driver persists the immutable flag and rejects new writable
> opens, but a writable file description opened before the flag is set can still
> modify the file through ntfs_file_write_iter(). The same issue affects named
> streams, whose immutable state is associated with the base inode.
> 
> Check the base inode's immutable flag in the write iterator. Also reject
> subsequent shared-mapping write faults in ntfs_filemap_page_mkwrite().
> 
> A child running as uid/gid 65534 opens both a base file and a named stream
> before the parent sets FS_IMMUTABLE_FL. On the unmodified kernel, pwrite()
> succeeds for both files and the data remains changed after remount. With the
> patch, both writes fail with EPERM and the original data remains. An ext4
> control rejects the same write. A separate shared-mapping check writes after
> the flag is set: the unmodified kernel accepts the write, while the patched
> kernel returns SIGBUS and keeps the original data.
> 
> The trigger requires an already-open writable descriptor or a subsequent
> shared-mapping write fault; it does not demonstrate that an unprivileged
> process can set the immutable flag. The public Gist contains the kernel
> configuration and result excerpts. The reproducer is available privately to
> maintainers for review.
> 
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
> 
> Gist: https://gist.github.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53
> Console output: https://gist.githubusercontent.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53/raw/74b3d0687049fd8668c05409c6455ece3d06c4c5/console-output.txt
> Kernel config: https://gist.githubusercontent.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt
> 
> Thanks,
> Shawn Shao
> 
> Fixes: f09c78bd6242 ("ntfs: persist immutable in the $LINUXFLAGS EA")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> fs/ntfs/file.c |   11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5ab0e3437d671..a01f9a4be1621 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -880,6 +880,11 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>   	if (ret <= 0)
>   		goto out_lock;
>   
> +	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni)))) {
> +		ret = -EPERM;
> +		goto out_lock;
> +	}
> +
Hi Shawn,
    While you're here, could you take a look at ntfs_fallocate() for 
streams as well?
vfs_fallocate() only checks the stream inode and 
ntfs_stream_validate_for_mutation() doesn't look at the base flags,
so fallocate() through a stream fd opened before chattr +i still gets
through.
    It would be nice to cover that here too, or in a follow-up if you 
prefer either in ntfs_fallocate() itself or in 
ntfs_stream_validate_for_mutation(),
whose callers are all mutations anyway.

Thanks,
Baolin.

>   	err = ntfs_file_modified(iocb);
>   	if (err) {
>   		ret = err;
> @@ -987,11 +992,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>   static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
>   {
>   	struct inode *inode = file_inode(vmf->vma->vm_file);
> +	struct ntfs_inode *ni = NTFS_I(inode);
>   	struct address_space *mapping = inode->i_mapping;
> -	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
> +	bool stream = ntfs_inode_is_named_stream(ni);
>   	int err;
>   	vm_fault_t ret;
>   
> +	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
> +		return VM_FAULT_SIGBUS;
> +
Hi Shawn,
    One thing you may want to consider:
    for a shared writable mapping ntfs_file_mmap_prepare() still extends 
initialized_size at mmap() time,so the on-disk state changes even though 
the fault later gets SIGBUS.
    Refusing VMA_SHARED & VMA_MAYWRITE on an immutable base would avoid 
that.

Thanks,
Baolin.

>   	if (NInoWofCompressed(NTFS_I(inode)))
>   		return VM_FAULT_SIGBUS;
>   

