Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855741;
	b=zcS4gbcWoeL4VWraDw4MW0NhjejyC6ooSZLmrX9c4T7XerrlUcuyuhHmUX11P3ui3LdL
	 R97rh4Ge/eCANLsUgO5D4NX29e7gWDqMkI+TexvioZ4MpF+Zhud7YfdtUHJd1uoR3+Whq
	 nRZPRXOKEY4/52JCpv6WsyWSG4pFC5xv5LpzxPItwq9VWdL+BmfFhXQw91G4I8GvN7evy
	 79fzxN7qbsrdrBImCPXEFKKflfVL6vu5mBoWTc++3ptj3mMcbieBIxUCcFU9Ipt9/X4bi
	 /sF5tVVHfQWQsuT0dBShGz7c8ajJDTaXbXMpfbNlFpxHsVwZJ4x+5TyyNnnatAZRK5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855741;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Cy3jLFuLOJaJMpBzKTecQh80j+co4m6jq7n5AID9Wbs=;
	b=zWPpuMXqVIYSRFbfyQGTzW7RudDkqM2l1hega52y4N3nSrx6wpBuR+LNcFs/0vyezZYj
	 PuNAHCwXLfTzxpTzQfo/WZT5EzM3slAboH31aKaDUWdUHbOr6yjWnxO5QCkf0cpsL7xjG
	 aSPrxbQaGLeBrQrFrrjuGAtdEAjGl5PZXPdx+NHgp0sm28jzzZV5t9iIsYkOXZHzR6/FZ
	 zeL+1vVSiVUGMYLowdpOtnTyuHY6uglaxMSDZ17ElWw4PF5ZY58s31IlKw9RgYP3h3yq3
	 EZJaBzS5FKVYabt9pEr72SuIjfDx34uBN1Arsul9BNZvVE+UEZvKHiQlphWxigybl/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AQRhhWYN;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F466606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 02:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F466606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AQRhhWYN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Cy3jLFuLOJaJMpBzKTecQh80j+co4m6jq7n5AID9Wbs=;
	b=AQRhhWYN4MBowHRkgnMIuxIJDzpZep2+xhU+eWPkffNwO2UYJMrFSH72SexjKP
	ZeZxu/djpVANc+BRX1UBjuwOnYZ2INBvY2oKqfDmf+RC3iIE0wXaRpDZ83p56Rja
	Hydd0UOnSCnr+Cv/2BNnCPUdFeivIFDJMzXoXabtHQnqA=
Received: from [IPV6:2409:8900:1fd7:d05e:9270:2749:f491:97da] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnr4QsXDhr4uvaTA--.807S2;
	Sat, 02 Jan 2027 10:08:44 +0800 (CST)
Message-ID: <20ff92cc-256c-4f33-9903-bf1c515652fc@163.com>
Date: Sat, 2 Jan 2027 10:08:44 +0800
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
Subject: Re: [PATCH] ntfs: reject "." and ".." as base names in
 ntfs_stream_path_parse()
To: Yihuai Zhang <ptilopsis@cuc.edu.cn>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20270101155015.1075266-1-ptilopsis@cuc.edu.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20270101155015.1075266-1-ptilopsis@cuc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnr4QsXDhr4uvaTA--.807S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy8Kw17ZFW8WFy3XryDAwb_yoW5Ar43pr
	ZrJrn3Kr1xJFyrtwnFka1rtFyrCrZ7Gw4DtFn8K34Ikw4FqFyagF1F9F18X3WvkFy8ZF1D
	JF4Yq3Z8u34UAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2iiDUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g0L1Ws4XC3m9QAA3I



在 2027/1/1 23:50, Yihuai Zhang 写道:
> With streams_interface=windows, pathname components such as ".:stream"
> and "..:stream" are not handled as "." or ".." by the VFS because the
> final component includes the ":stream" suffix. ntfs_stream_path_parse()
> currently splits them into a "." or ".." base name and a stream name,
> leaving lookup or creation to fail later in directory lookup with
> -ENOENT as if a regular file were missing.
> 
> Windows also refuses "." and ".." as named-stream base names as invalid
> syntax. Reject "." and ".." base names directly in
> ntfs_stream_path_parse() with -EINVAL using name_is_dot_dotdot(),
> consistent with other malformed stream path components.
> 
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
> ---
> Split out from the earlier patch per Baolin Liu's suggestion and rebased
> onto ntfs-next (8f2594c03330):
> - Prior discussion: https://lore.kernel.org/r/f9410958-427f-4ca9-af61-90d31bc17f45@163.com
> - Replaced the open-coded dot/dotdot comparison with the VFS helper
>    name_is_dot_dotdot() before populating @path, and updated the function
>    comment accordingly.
> 
> An LLM assistant was used to help draft the patch and changelog; all
> changes were manually reviewed and verified by the author.
> 
>   fs/ntfs/named_stream.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index 5b2998f81909..0aae8c692da8 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c
> @@ -185,7 +185,8 @@ bool ntfs_stream_unlinked(struct ntfs_inode *base_ni,
>    * @path: receives slices of @qname on success
>    *
>    * Parse the ``file:stream`` form when the Windows pathname interface is
> - * enabled. This does not convert or validate the component names.
> + * enabled. Reject "." and ".." as base names; this does not otherwise
> + * convert or validate the component names.
>    *
>    * Return: 1 if stream syntax was parsed, 0 if streams are disabled or no
>    * stream separator is present, or -EINVAL for malformed syntax.
> @@ -203,6 +204,8 @@ int ntfs_stream_path_parse(struct ntfs_volume *vol,
>   		return 0;
>   	if (colon == qname->name || colon + 1 == qname->name + qname->len)
>   		return -EINVAL;
> +	if (name_is_dot_dotdot((const char *)qname->name, colon - qname->name))
> +		return -EINVAL;
>   	if (memchr(colon + 1, ':', qname->name + qname->len - colon - 1))
>   		return -EINVAL;
>   

Looks good to me, thanks.

Tested on ntfs-next 9687ef0d60ef with streams_interface=windows: 
open("d/.:s", O_CREAT), open("d/..:s"), open(".:s") and open("..:s") now 
fail with -EINVAL where they failed with -ENOENT, and streams on "f", 
".h", "..." and "..x" are still created.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

