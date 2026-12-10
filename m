Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865919;
	b=1os6cMIFWCz4T2HYfdM4bJzEYu4Z2GShnYOvaWOl7M/lmypNYmeW0qQRf5SSGaf0g7ib
	 iYG0ika7v//35YjTYYSBE2p1kJ8wHa/ghnq92jF/nr9GSiVhuw+KayYwxVLCk1qgW9TvB
	 7+/DJpEd1SAkr6JPe1Mz88ZgScJ6Z1aDT3H/yjlCx1OaObG25SVLYa5LjULTeU4KZEWma
	 PZZd/W6RGPyYnnP56Gqy5IZEy03WQ910PW5Cv0dUETATYEiLCkKDi9KDgcFWnXhUC3Cpw
	 vDb2bM81oF3jgE4PGO/Xc+na2A9f4IGKTy7g9MbnUYSFX+PWgLrqU9unI29Bc/kfeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865919;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JDFURStDA42fvyefhCj9vtobPdjiNav0MTLqbE4zRoM=;
	b=LwQ4thA40uDyKOVT1GUTn/fafAMf+EiDD0Xs4fD2RtGLjW4VgXeaNi10K5Kh8wOUpYvZ
	 Xd7xeOl9S0qi9iESUHdf+Yp1ea0eVMjrAQ/PydA7rc0VgtDxVJnW2ktiE+MjJe4xNzO2A
	 brbD5vsAzBZnokREwrrQMwO8jjJQijZ8haid8hlUOGMvkXXRnm3wwiVhfRiJPmxw0qtxh
	 sgzpn3daO5o2qDWshaNH/Kh5iqpuGuhY1RxDNtCYfyfop4+6174xJzb8zAxLGI6PtR4XI
	 1FitCrAPyN0Lt5wcHjyjnBv35MK8v9yVq2YXjsMUdul2XWphgPV1PEpTE+2d7rCcXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=chS2SYF3;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8DA606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 01:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=chS2SYF3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=JDFURStDA42fvyefhCj9vtobPdjiNav0MTLqbE4zRoM=;
	b=chS2SYF3Ym/my1Um/Hm+knrvIANXQfsDnmB/aqAGd0YduHizmLUOSf3QxPquJg
	cAEUHgSJ4v6azjT4+grh/CT9JOf8tzd5TJfZ8uV9ktmDP+lx/0EcAVfVVRj2X8D2
	YU2KuWU5NDj9DUNZhurWbQhDISlT44eVx9boYToDh6dhI=
Message-ID: <5779009a-4ea5-4afa-9470-c1fa9a935486@163.com>
Date: Thu, 10 Dec 2026 09:25:06 +0800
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
Subject: Re: [PATCH v2 14/16] ntfs: trace named stream operations and
 validation
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-15-dand_wu@163.com> <axkLW1YRTVt_0M1g@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <axkLW1YRTVt_0M1g@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P8By_xlrL5+BNA--.9107S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUbsjUDUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hM91GsZ-3PCMAAA3c



在 2026/12/9 16:03, Hyunchul Lee 写道:
>>   	ntfs_stream_inode_refresh(vi);
>> -	return 0;
>> +	err = 0;
>> +trace_out:
>> +	trace_ntfs_stream_validate(ni, err);
> 
> Could you emit this event only when validation fails?
> Please also do the same for trace_ntfs_mft_map().
> 

Hi Hyunchul,
     Thank you for your review. I will address this issue you found in v3.

Thanks,
Dandan.

