Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039857;
	b=Or7Y1ljw7rngMWufusbfAOfgNngkDrUlaGwiqoOhlujMDeXGlQUVvrvyqmJUybGgE5y9
	 7NPFQrJOFGD5I2gfT+ANYOsX/DZRFEnSox6LoXqOh4AJcPxsFR/+HXhf0O8Ip3GoOGmlA
	 FeLhRwgvTSfMKnHR0xc/MuEZpMnv/I/LnZ0MFgIU0oDM7/ZjWPzFg6uYwyasgY5YQLgR0
	 k5pnQ1B8fwD7onwTrzBh4TuEXscPCQ4rfFI870op7BiNkGihWUuIWJD7Lc1cLzosa83Cm
	 eZb9BLsr8lrF4qXi0MrEAW4EQzR7baUONGOQaZrR9zT8ZWhxdv9WsoHIVz2mEjgZlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039857;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ZuukjnUjQZWquQIqERuXClbS4roxC44OI4NoXY2ESTY=;
	b=bJx2xGtHszeQ/X+i3RxXeQKEpFKB7coki1ThdifoE7VB70+P1IYTS835OVRrYEfHmU+b
	 0+Gnmrukkx/RpmA9vFPpm8FABxzjiWRtFKCmDldcpEz7ofA8dDxf3piHyYdncsA1zsr9c
	 G3xrntuG9o+j0VIjFflKq35HXwmjMGO2GQSi4dpXTUW8k6Bc90BxxIP+1l5t9MR8EhWg/
	 cJSJbDNRFhpyOaoqkfLdKg8bV+2MByA3uxNDdJr2Kwkzt5GfwaZNlbJksYq5dEW90BOhS
	 tEc0rHEX530I+s6ObArgC4ZD8jeyPj/WUoMtALa2c/SnogV856kVjIgRq9Er05XxzRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e1JGRysx;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05657606A31C
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 11:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05657606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e1JGRysx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ZuukjnUjQZWquQIqERuXClbS4roxC44OI4NoXY2ESTY=;
	b=e1JGRysxx+LUdAftveeEATZURLTpZaZ1bX839SIOPkl0iEektsE3a7jsBvtjBy
	3Vebn3OiV3kSRazKNZ4YIKJXWu8sCNfdv9A/zjcP3LsSoQepmPIqFIQMPMvmCEwn
	d97j1XHxdBShCw39djvhlLACCel+sZkhyn8KT/V/2cdbM=
Received: from [IPV6:2409:8900:6ae:3295:bdf5:7149:7d26:d2ca] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXv7KXZA1rYAUcJA--.10064S2;
	Mon, 30 Nov 2026 19:57:12 +0800 (CST)
Message-ID: <95d9190d-adae-4cc7-b9d6-08dcc4a9cd77@163.com>
Date: Mon, 30 Nov 2026 19:57:11 +0800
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
Subject: Re: [PATCH] ntfs: avoid lock inversion when stream base is the
 containing directory
To: Namjae Jeon <linkinjeon@kernel.org>, hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261130113755.27049-1-linkinjeon@kernel.org>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261130113755.27049-1-linkinjeon@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDXv7KXZA1rYAUcJA--.10064S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrW7urW3JFW7Xw43CFWrAFb_yoW8Gr1fpr
	Z7G34fKr1xJr1xKwsaya1YvryF9a4xWw43Kr4rCws7ArnYgr13tF17Kr10vF18ArZ5Ww40
	va1Yg398ur4UZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UKoGQUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hldKGsNZJlqOAAA3P



在 2026/11/30 19:37, Namjae Jeon 写道:
> The VFS acquires the stream inode's i_rwsem with the parent directory
> locked during unlink. Stream setattr takes the base inode's i_rwsem
> with the stream inode locked. If a directory index entry points back
> to that directory, concurrent unlink and setattr can deadlock.
> 
> Check for a directory self-reference in the common stream base lookup,
> after validating the MFT sequence number. Treat the root's own index
> entry as absent, as readdir does, and report -EIO for self references
> in other directories.
> 
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> ---
>   fs/ntfs/named_stream.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index b4bd6c7cc45f..8d5c8a32741d 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c
> @@ -311,6 +311,12 @@ struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir_ino,
>   		iput(inode);
>   		return ERR_PTR(-EIO);
>   	}
> +	if (inode == dir_ino) {
> +		iput(inode);
> +		if (NTFS_I(dir_ino)->mft_no == FILE_root)
> +			return ERR_PTR(-ENOENT);
> +		return ERR_PTR(-EIO);
> +	}
>   	return inode;
>   }
>   

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

