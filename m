Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123786;
	b=TLMokAHF0+QNjJga92lerMytS/NZHXikJxRgJKGYXjRjyOEOhuKUuZ720xAjuDz1hc6D
	 gTIvecvA8lRvp6OkaL1V+5PfX3itKDIoB2AuEXKXEkuKraeJ+8w3s+oOG488fZRemNvD+
	 wv1tP37JBiYrMqH+tFFkwJA1GkPZBCoFcmHjshwy5Govcull+xEfUph3ygWKO9Snpwh+Y
	 m9OtoW8oRRq4D5TKRroOUTDF46P1KkEhJLJi7oRwospdj+lyTXc5AKeTHNddY+wNkKtqn
	 HXnMvnVvHfm/1nmjZcv04PEE2p3VxltEaHrkpl21HT2crQ57E0qOIJo+/JiBDRcQkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123786;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VIX7JFiknf4frai5rgNEGQ9YL4zGZZnyKF8Ejn+T6/4=;
	b=s2tWPKd/UBtGUNrp6WMlcoeXujLckDFYOC1bEbi+jcBYETTA6Fpw/9+uzug7osTuGz3q
	 LxhzWIYpbj085Ntpg9RHqLvIFwwAL+6sIaDaftcq2RRyZ3iCU7WZcYDydbdIZ4L/EmAJG
	 N4LHnCbmdLLY7Bb1HcFXbViADdsSer/iBNU3703LCjFfa17v+yuFY7CHER3LdyOETcUCD
	 cC+eiUaUuyqrQc9ww58sOkKcb0iwh1HVhXdSkcLHlvWa4HSTOF+/79Ci0+C+dVQsyRVGu
	 K+n6qpMFs9LvVN7dFHhYoACmYXp2kW0AJ8ZA0QyIdffR7To3YQHa4qZuBF9jIQCEAjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ck2hfTkS;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72034606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 14:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ck2hfTkS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=VIX7JFiknf4frai5rgNEGQ9YL4zGZZnyKF8Ejn+T6/4=;
	b=Ck2hfTkSecithLpYiDjxJzrlhSJEYlduPmcBKThMxHvz/+5QK9Ztct/5cGhYom
	yw3wii97Gc7SPfwLjw2QvjCsgE2Q0+h63keIdaMz7y5t0JNwm/vV2Ra2hp3hHexI
	ptT+tMRFmVN+LQk56SJU0p9fkzRPyg5mdfBvmCd2XsRtQ=
Message-ID: <3ece2a62-5fe9-4c98-ad65-1402e7c88a68@163.com>
Date: Thu, 24 Dec 2026 22:49:24 +0800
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
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3
 emptied
To: Richard Varone <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, ntfs@lists.linux.dev
References: <799357af-cca6-4666-892c-0c48eb317e4a@163.com>
 <20261224033752.2632127-1-rich.varone271@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261224033752.2632127-1-rich.varone271@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgD3H7H0MC1rQvuuNg--.24369S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7try5tw4DWFyruFyDXr15XFb_yoW8WF1Upa
	92qay5KFs7tw1jgrsF9F1Yva10gr1rArZ8Xr15KFWfZ3Z5KF13KrWSgF1qyw1qgr10gw4Y
	vayDC3srCFZ7ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1c_fUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RRvOmstMPRQXwAA3l



在 2026/12/24 11:37, Richard Varone 写道:
> On Thu, 24 Dec 2026 10:15:52 +0800, liubaolin wrote:
>> Two cases are still open: after O_TRUNC, which leaves the attribute
>> resident, and after a named stream was written or deleted. Could you
>> test those on Windows?
> 
> Hi Baolin,
> 
> Thanks for testing the patch. Both cases work on Windows 11 Pro
> (10.0.26300.10251).
> 
> I used 4 KiB and 64 KiB clusters. Before ntfs3 emptied them, the files
> and streams had one run, many runs, or runs spread over several MFT
> records. Then ntfs (ntfs-next d2faffaa16da with the patch) did one of
> these to each:
> 
> - file: open with O_TRUNC, then write nothing, 5 bytes or 200000 bytes
> - named stream: write 5 or 200000 bytes, open with O_TRUNC and write
>    nothing, or delete it
> 
> After O_TRUNC without a write, the attribute was resident each time.
> 
> Windows reads the right contents from all of them, and the deleted
> streams are gone. chkdsk finds no problems, without and with /f, and the
> contents are still right after it. Without the ntfs step, opening any of
> the emptied files or streams on Windows hangs.
> 
>> I think accepting is right: the attribute is empty, and refusing only
>> leaves a file that can be read but not written.
>>
>> What do you think?
> 
> I agree. If ntfs does not accept the attribute, Windows still cannot
> read it. With the patch, each step above fixed that.
> 
> An AI assistant (Claude) ran the tests and drafted this mail.
> 
> Thanks,
> Richard

Hi Richard,
    Thanks for running those. Both cases are covered now.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

