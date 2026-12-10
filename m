Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865838;
	b=IBOxEJalPFashHEw1txjXMmSfrxa9wXOoH/iJAlorklOMQuqn2Y8bJclHhW3CRyGqoNU
	 3jjHfr0OcYVS2pAAN9QKb5ETYhRFkEWK76s8/syKI5kmqvPL3R9LMB0DqtrvNoGyOpasg
	 nk1BnfjQfu+h+5f0ufUFv+AJDKbufUbbP+JvMLUpZlAE4d7UJJNsv4CCHO3hXzFg4nD3/
	 KzyD3aB9GHKFOELz18e1k2Jg77nXaJfhM56/f5gB2HrKlzg9IensYwNtsejDSJAjUnskr
	 YDyze5iKxreBQin3r2PCaXTExSZWGg+DKwKCHUZZjkiGS8Go0hrReIZYVyHt9bqiI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865838;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RtfAloRhcM0ogMdPweGXyBixMCSWFDruaejHOE65Ez8=;
	b=vC5ygeTFH2M4BijcX7C6UGyUDvwaPASFtVBsMpXlrMHyZkSrQL5vGO/exg0LXtLApBhE
	 bRSpeA8GJYXDiImChVeBWJwN0DZBvSlblW57RYKD8wIvmWq77ZkjBkusN0cgNuZnPpVgn
	 ral3EDGH4yLzKM9yX0BePRid7f9bAknuDZXlnKCOqghYV/qY5kRpFpgWRgVuIQUGGa7+P
	 1ekT1dFNUXvHjFAvQbUO4l7X1BVhHBeWVz+H1MpzEcDsBKSYBsMIALLgoUmhprT3N5Hd4
	 Jto0ONewm2HqE9ne0Zz4TDKtqRH79C+FJn6FMZMB32V6Kf0/8HDjFp1a8/HuXC8bsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yt2CPIv0;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADB5606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yt2CPIv0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=RtfAloRhcM0ogMdPweGXyBixMCSWFDruaejHOE65Ez8=;
	b=Yt2CPIv0GwANmTAs3AD5uf504A02sbfYPfp+LSnRzvPkbxmg+ZlwNq2K8VbCAM
	3BYM24ZEYEFloH5GRcPF50zmblp6vfRVK4fxWn3uc4xCRmBFk83digkYRMxs3goe
	u0edhdbhQBjbmQpAUFmZjZrGS2DofNYaph5vok0BI4Ywk=
Message-ID: <649eeec7-60c4-4c94-a094-e8d83f2220d4@163.com>
Date: Thu, 10 Dec 2026 09:23:20 +0800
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
Subject: Re: [PATCH v2 12/16] ntfs: trace volume synchronization, shutdown and
 errors
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-13-dand_wu@163.com> <axkKh4Z2xt-R7Ren@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <axkKh4Z2xt-R7Ren@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3PxgI_xlr85ddNw--.6684S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUOPETDUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QkjumsZ-wmX8wAA3Z



在 2026/12/9 16:00, Hyunchul Lee 写道:
>>   /* A global default upcase table and a corresponding reference count. */
>>   static __le16 *default_upcase;
>> @@ -430,6 +431,7 @@ void ntfs_handle_error(struct super_block *sb)
>>   {
>>   	struct ntfs_volume *vol = NTFS_SB(sb);
>>   
>> +	trace_ntfs_error_action(vol);
> 
> This duplicate trace_ntfs_error(). Every error path emits two events for
> the same error. Could you fold them into a single event?
> 

Hi Hyunchul,
     Thank you for your review. I will address this issue you found in v3.

Thanks,
Dandan.

