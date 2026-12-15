Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330072;
	b=oF/iSzbQHouYLIG9I7I+sDPhWT5hxwIp6QG22bBYUM4aejTXzwyk97Aa7KHE6ZbisRBS
	 gWMgWcn+1svJXpNWIXUNeK3tqmwLLSV3FPjUgOU1kGox8Q9xgU1/rzAXoyL0/Px3HjHDS
	 a6Fv8f37A4BERn0n7yySsITbVszfM7Kh+XInrHKZQUiD8HyfyLer71RSyhzhwQIH843fk
	 GbruhchNXlm+ABAKjS19rpzV9DaANNs1Se0MXlaxVseao95ewZvOjGXFVKMG2iEMA7cL5
	 z33dHtxZnanJ+psmxdkp7oedguypppnh1AuHVh02gSdAXkJnDRQt1CQ2L/kwfG8hKzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330072;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7d1DjaaBuIf7+gQng/ou8B9bn4Ju/Ed1g+Az+aPwIBk=;
	b=yLJ9bXuk5emHSlRRK3dbtvq9faUwjMoQnzavzG2NSTIcAI3ItYnawtnc3WNGSQsKD9K9
	 QOedvd/IUfHl6wseechK1bdb35OZp1JxfNqPG6u7GZomelPXmahK7j4nMDvHl+QfgV/jp
	 t2HZRjtCWuXOcDx6T11nyUwqRVvtGguid4J5Kx0YoJ/mRRezlRxIjrkzskWBSM3Cw6YdD
	 nLqInt+iQ/9M0Wz5dYfCP77rhpx6P9/E57hrhE1XEeT1vINRxcwJMGOtpH93P83t12DjL
	 LapOMAa26Y29B9QycyOM79OyNc+a2UGEeJ5GU602eHeihs0CT6ki/bxmZKWjTBfpq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jf6WzZri;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A714606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 10:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jf6WzZri
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=7d1DjaaBuIf7+gQng/ou8B9bn4Ju/Ed1g+Az+aPwIBk=;
	b=Jf6WzZriqdkOyaqXe6sCgoDNNQsFGPNQ9+ygeLqcoVF+AxmYwBUwdfykCUuuxr
	/vv385DhG/7B2u0xG5AGtFTmPVbtSUiDxLx4Ci0+xdCbOn+yuU1Pm4kle5k6IhWE
	iUrujsUeqD9cJCjj587Ubr17+q9uqPSU5P7mSMhVb/b/U=
Message-ID: <144af98f-687d-421b-aeee-4aaebe19506b@163.com>
Date: Tue, 15 Dec 2026 18:20:51 +0800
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
Subject: Re: [PATCH v3 14/16] ntfs: trace named stream operations and
 validation
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-15-dand_wu@163.com> <ayCkiSStLLZSFUCn@hyunchul-PC01>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <ayCkiSStLLZSFUCn@hyunchul-PC01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXH8CDFCFr8LBnOg--.8370S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUjZXoDUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QRJ4GshFIQcnAAA3e



在 2026/12/15 10:23, Hyunchul Lee 写道:
>> -	return 0;
>> +	err = 0;
>> +trace_out:
>> +	if (err)
>> +		trace_ntfs_stream_validate(ni, err);
> 
> Could you move the check into trace event definition with
> TP_CONDITION? This keeps the filtering with the event and
> remove the extra branch from this path.
> 
> Could you also apply this patern to the other tracepoints
> in this series?
> 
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

