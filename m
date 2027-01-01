Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797500;
	b=qD1PlaKvZgmdY7DQGnlpKvOAte/sGQN20YPA2wugDGlOwqPoPgB3MRr6ZMLd8xi3LrJx
	 e75K71vt6aiOCob2J6s0p9HxsfIqCMSwdkhknuzmezgg2x6+KddWNU+VB/5Ype/o5/u/c
	 mkXdSQnP1DqL5/175r1QergknIL13zG+p0shWfyqvNRwhY3UDNxs+UTprugBPszxHkv05
	 dgbq5VkFoBMcrln4Z4duCubFypK1IVAoewmiYt0aq2WDOdmwoinN/nYt9Vv5aS3F5c5IX
	 cN76Xee9dZCtj7WGMOuSNfD/Vp1NVwsw2vaV/N/rn9zwMRXDgDyP9PlMCa7KGdJBQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797500;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=8aPt1REqtlcYfMzQRwb/wOuDZ85sl8arDemHJy36EiI=;
	b=zvdq7X+ke4KgvwLASc4+/2jxFGHdTK0QReQD26hTGmr+K2u3bY0IxjH6NqpCK9EMUuO7
	 W9gF4VTNyYQcTwxecwCPPfJ2u1x8h8ABlWcvy2iebfZpnZ4qSBQd68ZBx/4B0i/S72Ypq
	 VpJzfb/L0kcQEZp/lu1Q3LVLkYC2slezFjDA4VIQzpBKXPFgyjsP5F/a6i7BNbKIIegRE
	 O+LuebSa2bTRtC/TGypGIiyDI0Fd2LB53HfowDRtyPQ749SbQ1bU+0siBB32ccYiGJ89D
	 eyLcn4WORJ1t8IycwDQhPU8DM5qIbd2M6CptAKh1tU2o+r9yRHeWEvieZPf/q02M9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZA86BeBJ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660EF606A683
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 09:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660EF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZA86BeBJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=8aPt1REqtlcYfMzQRwb/wOuDZ85sl8arDemHJy36EiI=;
	b=ZA86BeBJVoFAT3fNCEPsEmuHrZbFJt2UaMD4BcWnL+RFtLTCrREbOA6Qk3MFTv
	xjXo3tnFTL2qADb41ZxxaMVRxPCzRSsW5jxpUn+BaFr2B1ywjHAALcFnTGCuBBZZ
	/lI+zXKMOvJsaaLr06d8YSuE2uoQzLTu/nkZ4LPVsfzFs=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnr1CoeDdrw6QjUA--.17797S2;
	Fri, 01 Jan 2027 17:58:01 +0800 (CST)
Message-ID: <0394b910-b655-4ce3-987f-0f61a013ba3d@163.com>
Date: Fri, 1 Jan 2027 17:58:00 +0800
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
Subject: Re: [PATCH v9 07/16] ntfs: fix compressed writes past 2 GiB
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-7-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-7-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnr1CoeDdrw6QjUA--.17797S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4UCr47Cw15uF1fCw13CFg_yoW8ZF48p3
	9xAFy8JFs7Gr1UGF4vgr4j9ry3W3yrGrWUJw1Ygr1fXFZ0qFn2gFyYqr1vqa1qgr93Ja1v
	v3yDG347W3WavrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uw18QUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Qnwu2s3eKn2mQAA3J



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_compress_write() keeps the start of the compression block
> in cb_off, which is an int. A position of 2 GiB or more does not fit
> in it, so the page index computed from it is wrong. A write that covers
> only part of a block then reads other pages instead of the pages
> of the block. These lie past the end of the file or belong to another
> part of it. ntfs_compress_write() copies the new data into them and
> writes the result as the whole block, so the rest of the block is lost.
> 
> Reproducer: write 64 KiB of text at 2 GiB into a compressed file,
> fsync, then overwrite 100 bytes inside it. With 4 KiB clusters the other
> 65436 bytes read back as zeroes, and with 512-byte clusters the other
> 8092 bytes of the 8 KiB block do.
> 
> Make cb_off a loff_t.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/compress.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index bd8dba3f615..94c91dae88a 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1634,8 +1634,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
>   	struct folio *folio;
>   	struct page **pages = NULL, *page;
>   	int pages_per_cb;
> -	int cb_size = ni->itype.compressed.block_size, cb_off, err = 0;
> +	int cb_size = ni->itype.compressed.block_size, err = 0;
>   	int i, ip;
> +	loff_t cb_off;
>   	size_t written = 0;
>   	struct address_space *mapping = VFS_I(ni)->i_mapping;
>   
> 

Looks good to me, thanks.

Tested with v9: a compression block past 2 GiB reads back correct.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

