Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960117;
	b=Yu6GMTaCtVf1s/RwJK+PaBaKcl6Vw9nQs02l+QyvqA/2fViAYXR/cCUI3Ic5oACa02Ly
	 pWR4+pubzn5nuskV3gjuTE0OylsgsE1f19wWvPxmstT5pafwFQiYipyP4DhhH9TbqAJ+W
	 5zYYg26qzMVrTjIlaxJ15QZ1PU/cVEimHbkCUhwiOKXYrARNovnMpeoFnG2FeSW4ukuqG
	 u4q5lYxGYl4p074D++yE0y0AdfE46xeppTfcZnWQUnC5BxWcmS6XUwONk7mRwDQHrRg26
	 B3yJx9hDHPsPvk6akTXNxAVEfGuSvN/v7T2M6UQhAGLUzubMfCBHgSas7VhUfgDZ/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960117;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=g+kIXt7LMa6h3L1G1jOchXCOaWG0hfu/Ip0ejUVMbJU=;
	b=zPy9kPr0P+fnYs3INGrL3U2DyQOFEx2djQTjj+ZL8DnRU/xawb26yycz8bv4YNGSadva
	 sAnecx4juWV6GpVJhzRbnhkSVm1MJTVLCRl4ods1MN9nIkZjcCPY8RwcMobzIRt9wt53p
	 oxas4hqidzBOmTZNWDbGOO7onwclcqPRCehJS23veNt6Erk48n0dtyemJXnlNEnxB6va/
	 DZzxP0pJqvJC6ec8rGpSt7ZUtTP/uV0d37Id4GpAHAKsRlvIDOvEaJ4nSqcVcwX2Eu1cM
	 bdWGqXd2hAf8jwtobydKuxyHTDWjNazb+rtS6cHhiAKfqqr+nXJr/vTFJbg/bQK+8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QYi49Jiw;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F15606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 03:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QYi49Jiw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=g+kIXt7LMa6h3L1G1jOchXCOaWG0hfu/Ip0ejUVMbJU=;
	b=QYi49JiwsJQHGROiBWZGH6AkaahFx9SMcoLiWsvZ4QiY/2LcgBVYUxxhUaiOcp
	7gjk2k/42fy0AJ3mVZiV5ko8v7cUxSzsSj6cGyU3ydAa8gFrG4MPRUYeAiB4mEll
	MEdG6XRfJsruJn3OVR13dUC+g55dsvtRIfNvQ+RhoReWc=
Received: from [IPV6:2409:8900:1a93:1297:92ec:52c5:fd1f:3323] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3nzJnbxtrtfLUNw--.15599S2;
	Fri, 11 Dec 2026 11:35:05 +0800 (CST)
Message-ID: <bf9d55ea-2527-4546-a9d5-6d0bc33c092d@163.com>
Date: Fri, 11 Dec 2026 11:35:03 +0800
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
Subject: Re: [PATCH] ntfs: rename the extent inode slab cache
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3nzJnbxtrtfLUNw--.15599S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3ZFyDAryDuF1DJw4Utwb_yoW5AF1rpF
	Z7Jr9xXw4xWFyakFWvkr4UWFyI939rJrWayr1UGw4xZa9Yqwn2qFW8tw109FySqrWxXFsF
	vF4UGw1kWF10vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gmXYmsbb2mMLwAA3D



在 2026/12/11 08:49, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs3 has created a slab cache named "ntfs_inode_cache" since
> it was merged in v5.15. This driver creates a cache with the same name
> for its extent inodes. Kconfig allows both drivers at the same time
> (ntfs built in or as a module, ntfs3 as a module). When both are loaded
> on a kernel with CONFIG_DEBUG_VM, the one that creates its cache second
> triggers this warning, added by commit 4c39529663b9 ("slab: Warn
> on duplicate cache names when DEBUG_VM=y"):
> 
>    kmem_cache of name 'ntfs_inode_cache' already exists
>    WARNING: mm/slab_common.c:111 at __kmem_cache_create_args+0xb0/0x410
> 
> The cache is still created, but /proc/slabinfo and slabtop then show two
> caches with the same name, even without CONFIG_DEBUG_VM. The classic
> driver used this name too, but the warning came in v6.12, after
> the driver was removed in v6.9, so it only appears now that the driver
> is back.
> 
> Rename the cache to "ntfs_extent_inode_cache", after what it holds. Only
> ntfs_alloc_extent_inode() allocates from it, and inodes for the VFS come
> from ntfs_big_inode_cache. ntfs3's name is left alone because it has
> been visible to users for years.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> Tested on ntfs-next 4c99144c5e44, debug build with ntfs built in and ntfs3 as a module. On ntfs-next the slab_cache_names reproducer [1] sees the duplicate name in /proc/slabinfo and the warning in dmesg. With this patch it passes, and the other fs/ntfs reproducers in the same repository show no regressions.
> 
> [1] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/slab_cache_names.sh
> ---
>   fs/ntfs/super.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index 39ff56cecf6..c091825e2c7 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -3045,7 +3045,7 @@ static void ntfs_workqueue_destroy(void)
>   static const char ntfs_index_ctx_cache_name[] = "ntfs_index_ctx_cache";
>   static const char ntfs_attr_ctx_cache_name[] = "ntfs_attr_ctx_cache";
>   static const char ntfs_name_cache_name[] = "ntfs_name_cache";
> -static const char ntfs_inode_cache_name[] = "ntfs_inode_cache";
> +static const char ntfs_inode_cache_name[] = "ntfs_extent_inode_cache";
>   static const char ntfs_big_inode_cache_name[] = "ntfs_big_inode_cache";
>   
>   static int __init init_ntfs_fs(void)
> 
> ---
> base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
> change-id: 20261121-b4-ntfs-slab-name-d1bc8d730a82
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

Looks good to me,thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

