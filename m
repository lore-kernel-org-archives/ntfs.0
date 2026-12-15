Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316786;
	b=nggAetNV08tvbYKTsM7Tn+Jh+4VxW6Z042+epqN5REvCFfyCDxStxUS7M/VyIGjQvtHY
	 XHps8nQfdSXwIYbeR0zCN79nKJ8tg3kecyE75C9uuIpPchaj/GwE7GgJqUyg+nABUysli
	 +W2CtwUW0kJn5ABCdbpU8pJjBJn2Fwhyl2dZQDJikFWFtdjnqD09fDiZAXUO73Hg8T4jX
	 fl8MphGkBjdl9gvQNrnkCjwwaCPromVh3ilUam25pEWxY6vqt7ZNtFTanylX5lMupUoR+
	 dEFxoZ/MXA/YDgUUL600d6d1jgYqm9vUY8/7ow1vy5aFEBNXrLCjlcY+nYQSP25qScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316786;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=I+2+axqlHgKckxeCShGZb7pKy8xt9auRxE97NQ+iPds=;
	b=hKHgJOdApP1/sLDZidngOYP7wHPlork79xaWvvKYpSB3lgys2U1pWVptcumMAYRCGF1v
	 XLuy964q2Fe8gRaRPxodzYXtantvBLVUGm1a4hKihDvyfUYmQo3T9xDTPux7vLa2MqitN
	 yDwHZUN4ua97TI7JI7sLk1og87wYkFqnSokkLwZle/4g8NUP0b6/gYELEiTsicVxKY0v2
	 8zOKxNHpFeJybvBN81W4hG6LCE9RXS4ujiBwdLdKNf2htLa59MLbviRaqsGbgXgHDGRLz
	 Xly6ABtDqnxiS1bQAAz9971fntiJeAoAHUtCfP7iciywX6OVPPB4sZtQF9yjnsOpLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="jY/7vuB3";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FED7606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 06:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FED7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jY/7vuB3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=I+2+axqlHgKckxeCShGZb7pKy8xt9auRxE97NQ+iPds=;
	b=jY/7vuB32+u4TvapT+c5XJepj3nGc3i32f6RcsVlJsPsmZO78f7HvCyJhUeIiI
	zkHuQdSsNRpnK26RWzfU5FG/+rVNs2QemYwWlSJZujEoribq7ikOzeaIf2aZuNFF
	zl5Wo7ISfSvh6Qg++2TlDLZgTMKwlNspYwOUA593ctMgg=
Received: from [IPV6:2409:8900:1e87:de41:c08:e3cb:b9c0:d79e] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_3ST4CBry+OAPA--.65156S2;
	Tue, 15 Dec 2026 14:39:17 +0800 (CST)
Message-ID: <51f19aa9-bd06-43fa-85c7-4c7a66471f00@163.com>
Date: Tue, 15 Dec 2026 14:39:15 +0800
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
Subject: Re: [PATCH] ntfs: zero the clusters fallocate() adds before the
 runlist shows them
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_3ST4CBry+OAPA--.65156S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWfWr4UAw47AFykAF1fZwb_yoWrZr1Dpa
	9xtr9xtrs8Wr9rKrs7Kw17Xa4rW3yrGr1DW348Xr1xZws8Xw1xGFyDKr9YvFyIkrWkGF1D
	JF4Du347urZxZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hZAC2sg4JaAfwAA31



在 2026/12/15 09:13, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_attr_fallocate() fills the holes below initialized_size with
> ntfs_attr_map_cluster(). That puts the new clusters into the runlist,
> and ntfs_attr_fallocate() zeroes them on disk only afterwards. When
> ntfs_dio_zero_range() fails, fallocate() returns the error, but
> the clusters stay mapped, so reads of the former hole return what
> the clusters held before, data of deleted files.
> 
> Pass zero_new to ntfs_attr_map_cluster(), as write faults do. It zeroes
> the clusters before it merges them into the runlist, and frees them when
> the zeroing fails, so the range stays a hole. The zeroing now runs under
> mrec_lock and the runlist lock, so fill a large hole in steps of at most
> 16 MiB, the limit writeback uses for one mapping.
> 
> Reproducer: fill the free space with a file of a marker pattern and
> delete that file, punch a hole of 896 KiB into a 1 MiB file, and make
> the device fail writes (dm-flakey) while fallocate() fills the hole.
> fallocate() fails with EIO, and then all 917504 bytes of the hole read
> as the marker with 4 KiB and 64 KiB clusters, and 506368 of them with
> 512-byte clusters. With this patch the range reads as zeroes.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Reported-by: Baolin Liu <liubaolin@kylinos.cn>
> Closes: https://lore.kernel.org/all/ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com/
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> This patch applies on top of v10 of "ntfs: delayed allocation accounting
> and stale data fixes" [1]. It uses the zero_new argument that
> patch 13 of that series adds to ntfs_attr_map_cluster().

Hi Ernest,
    Thanks for the patch.
    Since this depends on patch 13 of that series, it breaks if it gets
applied before the series does. On today's trees hunk 3 fails and
ntfs_attr_map_cluster() still has eight parameters.

    Could you resend it after the series is in, or fold it into the
series?
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> 
> The reproducer is tests/ntfs_falloc_zero_failure.sh in https://github.com/xerrni/linux-ntfs.
> 
> [1] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
> ---
>   fs/ntfs/attrib.c | 18 ++++++------------
>   1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 9d09277bc31..8972cc55ace 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6328,6 +6328,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
>   	s64 lcn, alloc_cnt;
>   	s64 rl_lcn, rl_length, rl_vcn;
> +	s64 zero_max = max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
>   	int err = 0;
>   	struct runlist_element *rl;
>   	bool balloc;
> @@ -6406,7 +6407,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   
>   	/*
>   	 * we have to allocate clusters for holes and delayed within initialized_size,
> -	 * and zero out the clusters only for the holes.
> +	 * and zero out the clusters only for the holes.  They are zeroed
> +	 * before the runlist shows them, with the runlist locked, so a large
> +	 * hole is filled in steps.
>   	 */
>   	vcn = vcn_start;
>   	while (vcn < vcn_uninit) {
> @@ -6438,22 +6441,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
>   						NTFS_INODE_MUTEX_NORMAL);
>   				down_write(&ni->runlist.lock);
>   				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
> -							    try_alloc_cnt, &balloc, false, false,
> -							    false);
> +							    min(try_alloc_cnt, zero_max),
> +							    &balloc, false, false, true);
>   				up_write(&ni->runlist.lock);
>   				mutex_unlock(&base_ni->mrec_lock);
>   				if (err)
>   					goto out;
>   
> -				if (balloc) {
> -					err = ntfs_dio_zero_range(VFS_I(ni),
> -								  lcn << vol->cluster_size_bits,
> -								  alloc_cnt <<
> -								  vol->cluster_size_bits);
> -					if (err)
> -						goto out;
> -				}
> -
>   				if (fatal_signal_pending(current))
>   					goto signal_out;
>   
> 
> ---
> base-commit: cad04a09878307248032c01c8185cba3acb342c7
> change-id: 20261214-ntfs-fallocate-zero-126ad1a557e6
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

