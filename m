Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214132;
	b=S5eKjHt0lrbFfVNWieUQVTM/r92Tb2qoIIm8YX1JONsUgHs2r9E9qcOY6QMXoeOY3JCm
	 +cZvSQSd7DHrRaEt5Yyz/z8O9xv6ox8ZSwJ4vAeMRVn6wlovKAbweC1XtKyIcYBpeBb4M
	 AlEvJqsiWrNSWf+ARaEd3Etg1peb9aqO8DFJaA1W5SKB2sj48lU7zgm3/V+oWYDW50eUB
	 xtyxYG5ps80f0Dy+if46QCbbq7Fax7fuN379nM6wVNrfWyAFmSMUSmVbDFPPRIEq6LE8t
	 ZDfmCSthqQJAn9ybaBR1kTzOFZ/y39j3/sOMTXHw85gQQYalfnIPpJuE0j8zfLBVxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214132;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rSRmVslm8nzQT3jYiC0eIITU6j1WREOHUTBpH8tIWeY=;
	b=uGNWXHfG4PEY2aT2vzFbiMUkUG4lQaiYVikVdCC97UTKPMc0OFMTsHI2jdSZoszzzGT6
	 TXhI5ErR8vK6pycLytyt5Q7wucrFp3PkufHNVW7LOjNw18yscvchDVZwq+pt2cIwa7D3N
	 t0DHq0p0z+gEF2ZEHc4a1f+npjY2+ZrQJlziRRMJloXrxfcfEe/1EyhFQRFj9CzgY7iLV
	 srTzOMMNuawFkc7W/8S5fw7cGk/wFsMkI5iJ2Wb0UlFUezh33cdjKMj88rdIjgqiwAo3j
	 5khYopsEvnx+cUoMK9LNX+kBkanS0CIufQfj4ZLV5q9M/PCNpJXfthdHyN8+e3I3T3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d4kcgDku;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DC3606A323
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 12:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DC3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=d4kcgDku
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=rSRmVslm8nzQT3jYiC0eIITU6j1WREOHUTBpH8tIWeY=;
	b=d4kcgDku+1LIg5aokCA8QREcBFDDwsN+BFHhBaQBk2tDc/XyL5ZoHyK0SPW9Rj
	tmS04LXYNr7rCamLFIErbB1n1zKMHcdmaWsIT45duybMliSOJB/IE5+QCnv7m9NS
	sZjkwtyy4Te56nSPJw1BRw4TutI/1X2Rreu4WSV5Lcx84=
Message-ID: <2aed0a58-1828-46e5-aaf0-c9056b767126@163.com>
Date: Wed, 2 Dec 2026 20:21:50 +0800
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
Subject: Re: [PATCH v1 16/18] ntfs: trace named stream operations and
 validation
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <20261201082724.1167008-17-dand_wu@163.com> <aw9_gtYdzup5bkq0@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <aw9_gtYdzup5bkq0@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3179fDRBr5t8rMA--.13020S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUb7KIDUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QA60WsQDWAn3AAA3v



在 2026/12/2 10:16, Hyunchul Lee 写道:
>>   /*
>> @@ -620,6 +632,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
>>   	}
>>   
>>   	base_ni = NTFS_I(base_vi);
>> +	trace_ntfs_stream_create(base_ni, stream_name, stream_len);
> 
> Please check whether This event is missing for NTFS_STREAM_IOCTL_WRITE?
> 


Hi Hyunchul,

Thanks for pointing this out.
You're right, the ioctl stream creation path is missing this event.
I'll cover that path as well and test both creation paths before sending v2.

Thanks,
Dandan

