Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865863;
	b=J7DYtAmW0IVHvPd3OMjpRl2wc8prIvBEseELEENmomIqCF4DgiooiR+OQOBoUuRGvvf0
	 ySbAikaYHw+Wsq4JQXJB2lZtak9EfJkn3Mq85uyNPDPO5F1tOcqy5yIWhRJQ07vCQKyCD
	 mSrGsVyCyKKnSD3kby8zYzxcNPGAg9aWX1d0O4jpdzr0hX1TReZPHsfZK/QOKn8Sx4y+6
	 X0rsi09K39BgYao6UPQHNo3MZ/xGJDav4T4cxZKfzQvDjlxPT2azHyaIiLlcMYRXxbYSm
	 7OK5xWivB7q9F5FJM0SZSkOr2nHK3HfG6UedmEmMprWZJ1RUS42t0tAFNeZq4u4Ntlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865863;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YrwkaWOtc/TYT5KKtY1XQjVQ+nC0+LiTdfvuq7nJJBE=;
	b=CMtHS0BoOdL51pCE74Qtx8Itajdy67AIsTELfSZ8E4Wyb2LedwCCYSy2X6AvIN4UprTu
	 iyg0jAUdheuNA/diCJAuDA5AzypsYrm1Q1mL9RwmhRzpfvVntHIi+D6zIHvakB4AZur5X
	 gct8S9UydJJDiGgyDQb+OwnfuUvVxRHg+/Tn88KigBeEan9FEhyCnMFGB+flvb+uNk3Rq
	 i/RhLFqEp4hc+ikmULGDoiPEviPc6+lKiYd5QWOIz5Ki/7ZY466vFK/mWm+yyb5lPrrxz
	 7dO9RFy5Dllm2+OqO51R8H5719sovQ3Fo7FSJY7EmVkMV55VNzXxgNEEQclU7AqaYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WAjDO3wI;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5E6606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 01:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WAjDO3wI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=YrwkaWOtc/TYT5KKtY1XQjVQ+nC0+LiTdfvuq7nJJBE=;
	b=WAjDO3wIpQ+U0j2zkpYu81kvuXeZ6osyWnkpX6XR+eCszhCYC9beXT9/+mVQkY
	HPFc/3HoYmjgY1b9chl0ZY62Lv/euqKxMUHJ7GlSVB0aai8o49XJUR3PrdNX2wc+
	2USYLhBLAAIRsvaHGibn2k+b3HtoVFwMTxe7pvDDGXmyI=
Message-ID: <02680e58-54ed-43d4-b767-309dbc560353@163.com>
Date: Thu, 10 Dec 2026 09:24:04 +0800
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
 <20261209023610.1469006-13-dand_wu@163.com> <axkKolhnaURYLhSh@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <axkKolhnaURYLhSh@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3T4E0_xlrCqp6Nw--.28736S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUOPETDUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RUuxWsZ-zWh6QAA3n



在 2026/12/9 16:00, Hyunchul Lee 写道:
>> +trace_out:
>> +	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err);
> 
> Could you also emit this only for errors or transitions to avoid
> unnecessary events?
Hi Hyunchul,
     Thank you for your review. I will address this issue you found in v3.

Thanks,
Dandan.
> 
>>   	return err;
> 
> 
>>   }

