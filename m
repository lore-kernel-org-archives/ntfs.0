Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865796;
	b=jpQmxK2bh9ZFflaR3RO7V1gxmMN1KIeRWFACypJ+0ZKWEXRtr0Fnwp4332fyzSulbqdT
	 KcPh7vQDOE9ksekFovwaC60zzBToqW7jf+B3Vd4W+Fq1v1Ba6/HnNNzX2BJAu6qB2wfam
	 TweW3MyeeNYNWmhboSj8x/Lgv4CAf/AvIFMoEzIpxREcXDYB/+p3cXUTmlCNUWMJ1uAn8
	 d4p6GIg4GZEZM/4vLEJbr4O8N/NeMmrDNkaWQL5OqWnzlnT0I6qbSQ0BJpIIa5Cryyc7S
	 kugEcetLFwj8odPflKC+RzRJhMermHuDUPxOIL1LxOYoxfAiAKLcNtZ516FC9AyjClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865796;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ykB4KJPmqpI5QN/eSfALdNVeKeBWEV5REfoMDRIIiHc=;
	b=c/GnXYlvjbLgFRwxfeeQ4N3Rhr9Si/fTqpjSIk1bYmvxvqpl21/aOKjFQ7iNBOPIWg7A
	 F1vArpZv/rI+UmC1neIWytX0j7BjVhBsOBC6hKn/b+EawT7zlUmRnKBCGPQgA9a+7csKU
	 sm+zy6W71JZuPLpevReNiQ43UoP8MchNCC841kPCpV/L7bPNIC6UHudecO/O6PIAU8EDe
	 xslvUkhqi70n6+T4sEkROH8RBx89OySGEzeelFDlZxEBERATlxXD340/t7TSrCrVcny0v
	 kngSNM7VJ4ZYKP+JXoNL5JirNlPrDAKEVBK3NCG/jDmhWqS1oAwjmmIF5wnp8qo6F9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z55WzCDr;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424B3606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 01:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z55WzCDr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ykB4KJPmqpI5QN/eSfALdNVeKeBWEV5REfoMDRIIiHc=;
	b=Z55WzCDrIuHraMUtWE/fCmaA8TmrWYrQdWGGI9SmRRofGMKFZVOFsN3Jr7G8l2
	ph9b4BCXFZd9He5Gs8YmhajCg61COl5tCpL+nCEeB6kUbzClhvpA80L+ADrLE24q
	5yeWTXC3rBxEf4sUZuQv/e7zXiTOT2UC4OYsAuhGRrl2k=
Message-ID: <f397ed01-d862-495d-9dbe-d0a5c4d87032@163.com>
Date: Thu, 10 Dec 2026 09:22:53 +0800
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
Subject: Re: [PATCH v2 02/16] ntfs: trace cluster allocation and freeing
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-3-dand_wu@163.com> <axkJ500jOsh6pmfC@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <axkJ500jOsh6pmfC@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgCHaSnt_hlrwtE2LA--.21206S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr1ftFWDJF47tFW5Cr18uFg_yoW3WrXEyr
	15urn3KayUXr4qyw4akrsxKrZ3ua1xC34kJr9Yq3W2ya1rJayDKw1kGrsxX39rtan7GF98
	Crnaq34rCryjqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUtEf5UUUUU==
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6g0cs2sZ-u2hegAA3y



在 2026/12/9 15:57, Hyunchul Lee 写道:
> Hi Dandan,
> 
>> +	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld count %lld rollback %d",
>> +		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
>> +		  __entry->attr_type,
>> +		  __print_hex_str(__get_dynamic_array(name),
>> +				  __get_dynamic_array_len(name)),
>> +		  __entry->vcn, __entry->count, __entry->rollback)
>> +);
>> +
>> +DECLARE_EVENT_CLASS(ntfs_inode_result_class,
>> +	TP_PROTO(struct ntfs_inode *ni, s64 ret),
> 
> The result is stored as error, ret, or success depending on the event.
> Since these names become user-visible once merged, please keep use int
> error.
> 

Hi Hyunchul,
     Thank you for your review. I will address this issue you found in v3.

Thanks,
Dandan.

