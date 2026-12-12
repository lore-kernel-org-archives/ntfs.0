Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057541;
	b=5m1tVgp8U9+4WXaHJNwcCpMU7CxrmsZpY/68oAfnjyWXI5vTkrLFB5L1GJVfWeNGmA96
	 NDtX0EwIpn3aO4e5fMxLj/ozg+3aUpyk5WWfl6M+YLOVYH84kzAcxvx2HL0BTOhr557iA
	 oPKPvLm6Hr5yO5xGhSxSevfa8O1fOOHHCrVhVqoMJ4cq1bEkhOAESPfUjyO9/tVLwp8MN
	 soFf6PHCrkCbYdVL3JwQQc/gQWxNbs/Re3KHudfJn567LVISXpTznWsa/PB0xtI/MTwww
	 Ub4IQMsEYfUav4uvthvC3+sQAvEuv7dDHYHDDIY4rW4DxYa2wyfg6M9xidI5/a4Me/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057541;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=oHlYhA4rb62cC1tbIV6JbwbTyAnWMKVtHwQVQf1sau8=;
	b=yYsv7HE86/oHgHvjSNivkIuX0w0nX8+ePzXodxDlbLAKhQKXUFiQ4kpVwQqExyvpqel+
	 RJelnE6glP5+x7Purnvfm9hnnkub+bcIWRqMnIP6K10AR5cMnGG+I+/L2vEoTsvzAnVL3
	 fUJbm9huxLqb5VeMuQPP5/aK4lQlOgD9xdmCommmtwtaGBPvKKctsH2oFdG0fH2FwjbJb
	 jemsmuWaYMWdwI/wbl13Hv/eiQTuxh+B39NQusVjZF2yVA+uJnc5aQ7/XREHxX6pvWOHV
	 pukf2bPqnnLlXLbNXN65I2Kp1KbSt1p5XUuW4OIqqcix3qW3GSyNAPgLnr9Yq9J6raw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ko9SLJnr;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5319606A31A
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 06:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5319606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ko9SLJnr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=oHlYhA4rb62cC1tbIV6JbwbTyAnWMKVtHwQVQf1sau8=;
	b=ko9SLJnrxLYtVTfaWnZ2NWCcIg2OS74dBsRE/vxuz0NTxqTzzQ8wT6gC1w5JkE
	i5tcdLc2O2b3BIaPsriAA70PddhlDhaGm9JWK5Gx2MbTGEwYsAIaNB/Il8BMUALp
	5s61hkJI9HA2tCjeKt6vmoweVphpri9sxfksCTQjhWKAI=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wC3kyD86xxrtuzYOA--.52224S2;
	Sat, 12 Dec 2026 14:38:53 +0800 (CST)
Message-ID: <f549dd57-1720-4174-b52a-08376fdeb0ee@163.com>
Date: Sat, 12 Dec 2026 14:38:52 +0800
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
Subject: Re: [PATCH v3 4/6] ntfs: do not consume delalloc reservations for
 compressed writes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
 <20261211-b4-ntfs-compress-fix-v3-4-bb0a356aa6e2@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-4-bb0a356aa6e2@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3kyD86xxrtuzYOA--.52224S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4UCw43Xw4kur13uF4fGrg_yoW8Kr18pr
	Z3Kw1Sqa1xJr17JwsxAr40gryfWa1rtr4UGw10gr17uFn8XF4Sga4DtrnYvFW8CrWrGw4D
	ArWUW347uwn0vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UcJ5wUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6R0c5msc6-0ZMQAA3H



在 2026/12/12 06:31, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_cb_cluster_alloc() passes true for is_dealloc
> to ntfs_cluster_alloc() as if the compressed write were writeback
> converting a delalloc run. Writes to a compressed file never reserve
> delayed allocation. They go to disk right away in ntfs_write_cb().
> So the allocation skips the check of the free clusters against
> vol->dirty_clusters, may take clusters that are promised to the dirty
> data of other files, and then subtracts what it allocated from
> vol->dirty_clusters, dropping those files' reservations. Writeback
> of their data later fails with -ENOSPC and the data is lost.
> 
> Reproducer: on a 64 MiB volume, a buffered write without sync takes all
> but 16 free clusters. Then 512 KiB of incompressible data is written
> into a compressed file. The write succeeds, and after sync and a remount
> 448 KiB of the buffered data is lost with 4 KiB clusters (504 KiB with
> 512-byte clusters).
> 
> Pass false for is_dealloc, as other allocations without a reservation
> do. The compressed write now fails with -ENOSPC when too few free
> clusters are left outside the reservations.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/compress.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index eef9a21ac80..1ddfcc395a4 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1365,9 +1365,13 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
>   	if (!rlc)
>   		return ERR_PTR(-ENOMEM);
>   
> +	/*
> +	 * Compressed data is written right away and never reserved delayed
> +	 * allocation: the clusters reserved for other files are not free.
> +	 */
>   	while (got < count) {
>   		rl = ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
> -					DATA_ZONE, false, true, true);
> +					DATA_ZONE, false, true, false);
>   		if (IS_ERR(rl)) {
>   			if (n && ntfs_cluster_free_from_rl(vol, rlc))
>   				ntfs_error(vol->sb, "Failed to free hot clusters.");
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

