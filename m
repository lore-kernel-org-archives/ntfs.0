Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329981;
	b=pcFkzVbV7GZTcQmBdJ7CT1DK+txyLkByBhhl5RDudgd4DoQVJYcWyP258pb6x3Z4d+0R
	 FZv+9XRFTIEK74MpIK5VFvykLVT2fqJeJSlJnQXFm36vmmQtEtVByNMdRLuvJHQD46Qcn
	 1vj0vwQ6m5QI/rlglx/dxWC4pyaZddcNQz5/Cdx0p580VoDuppM/IxWbXUtyuIDypjGjK
	 jEvSPb7aqqpavH6QKJ47qSaOgpXUVSSef/1ZiCg73dePG+xZkewlLwp2oJwh3bXz1dGLy
	 DuVrnF9ze2H/FwUWUpK5WQAn4GkaLj9h8ffVCA4wcPPDv/P2hKpuvQAVQHfU5O0n/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329981;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/XONTKIdu1DiHAYBDsGNw1MkMSLfN5iOpD9eqB3R1DQ=;
	b=d0sx6/PQKV9bDXxXpcH/qr0unjmV/sbWmhUiQFKjf5Aaz062ku/OpIisvP/0QZZzXVt0
	 yV2dUAqTFMQ27jZdUIAviYv1AqjQ0aaIj0SjLKvhZ+wS8wWswZekEEen/Lsw9YEwe9AUE
	 2CbAaoET/ZBjpddmHmqvVxHz41DnbTymz6VhXgJvFeBUnY0xfGJ+nviixwNsbuoJzIPL5
	 uv+MsLVmVbVFj2lQsRurDu2WXs9tDVd2ok5yBY+bDi/UXmYfASxNCQXpzpQdshWKjIoIh
	 Jq7mNXLkCdg37WO0VIh8ZFs2iJNOkIDQrNsX3uCYhOFVkBWXWK2WbounUENifNlSJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YGIrwb6Q;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D732E606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 10:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D732E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YGIrwb6Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=/XONTKIdu1DiHAYBDsGNw1MkMSLfN5iOpD9eqB3R1DQ=;
	b=YGIrwb6Q6mnbgingh8Mh1kFe++X1GrB2t1SAAJAEJb3qIyZu/rXHmr2slxPgI5
	mpK5yPH2EhQJ8/L7gyPf9qgTSIOiHSdPMB7ou7mzx7xQigTOVW28fw8HUfH5IQtC
	LwowvhLo/c6N8TFLKb9ES6Z0H9RjdVGnwVXU1SRi0m1nE=
Message-ID: <eda9b37a-b016-4d25-aa9b-fcec128c876a@163.com>
Date: Tue, 15 Dec 2026 18:19:09 +0800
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
Subject: Re: [PATCH v3 09/16] ntfs: trace delayed allocation reservation
 accounting
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-10-dand_wu@163.com> <ayCkfbciDQcXxyW_@hyunchul-PC01>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <ayCkfbciDQcXxyW_@hyunchul-PC01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3HwMdFCFr3GdnOg--.52809S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrXF4fAr1DCw1fWr1xJFy5Arb_yoWxWFc_Ww
	1qkFykt348Gw1xG3WUKw15XrWfZrWkXr1q9rnY9as2v343GFW8Jw18J3s3Ja1xAw17G3WY
	yr1kK3ySq3ySqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUOB_UUUUUU==
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6R4vxmshFB4MQgAA3Q



在 2026/12/15 10:22, Hyunchul Lee 写道:
> Hi Dandan,
> 
>> -	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
>> +	clusters = ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
>> +	trace_ntfs_release_reserved_clusters(ni->vol, ni, clusters);
> 
> When i_dealloc_clusters is 0, the tracepoint records clusters=0 event
> though no reservation was released.
> 
> Could you use DEFINE_EVENT_CONDITIO() with TP_CONDITION(clusters > 0)?
> 
> --
> Thanks,
> Hyunchul Lee

Hi Hyunchul,

Thanks for your review.
I'll go through the comments, make the changes,
and post v4 as soon as possible.

Thanks,
Dandan

