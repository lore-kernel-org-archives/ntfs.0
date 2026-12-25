Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165473;
	b=ocqcIhxHz5be2VBEY57U0V27ZTZzka/mmiJcBCJo6X8zhqwhkQN2bgrLRUHRoxp711f2
	 aC+kdjkXuJsXzROARxyuIQOy8yUoOwJMgOCPRwY8V1aliESu48DwsyqGYJNsGfPhbWFmI
	 RPGKI1Drpid7PHyqWxpH+lEqaKVGS4I7VoV2oAIXjFAr67880KqAd3+WMiBWFCnZp0Llt
	 ewiqtS6/RPaOLQnluVyc0/ro1QRjI5SDlCEPM9cajh/B+ZFvl05b3W0nRxzGgm7JIcQLA
	 4NaS/0d5HdSi+mj2jsql8bYDSSZ10N2ZoDF2FWiXn8oInOd3a3zOOwvMlZqp8nqXjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165473;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=+SHaz/S+ZS6LOBFIH4qqVF5ZoWSxja9nIu6KIJ1w4p4=;
	b=E4IuRUFJb8jgCTVDy0sY/vWXfSjTRD1tgXR6aqdwlPxfLpjYoZSI4a7vs6SEL8AaWe13
	 UgcaU/nFhSSABU9IiIyyte4eQhBZhwwlvmt3qXFyeeAjPJXVvM1uJCeVrNNoiImfAuGpV
	 2KsGKJBXYn45Ch1WWbeZQenJfe81+u6SnHwLZNGZLm6cDpJcZY9R3SPAyBn08YqhtKImv
	 mgR+IqcSRhVLPqu2XQUePocYHPqjO/vuvNQ5GqMhOYkUm0XPUQ8Xj7HRvhgB+2+7qrKDW
	 Yl5I0cGN8GKKBKDl7SOvueZolXpvhkyKMX5DmyZ58rM//I4YnT92yH1p917ffg8O1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gJqXRpgg;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE251606A33E
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 02:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE251606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gJqXRpgg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=+SHaz/S+ZS6LOBFIH4qqVF5ZoWSxja9nIu6KIJ1w4p4=;
	b=gJqXRpggLmJgkn2XsYam9FkKgt0zjbl/dVGXxq6wlHby8j+TP/hJFcs4FW8o9L
	QBXMuWUW2K9GhfQpTQnMQ1pPgwOhFT+jrBbWcDYjY2nAayO2EHpAm81veAHtFZ7C
	tdk5BMEM8Ux6NeA8czESMij5xr0lrEhWAlCec84tKC/Bs=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3PyPK0y1rDowANA--.6614S2;
	Fri, 25 Dec 2026 10:24:11 +0800 (CST)
Message-ID: <e8900c6a-61b6-4c72-a9f9-a87be4b31f42@163.com>
Date: Fri, 25 Dec 2026 10:24:10 +0800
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
Subject: Re: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
To: Namjae Jeon <linkinjeon@kernel.org>, Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
 <CAKYAXd8qRfGsQDUNOk4Ob+rXxkpLQ+bHyM5xWiTDMZZGMVU1aQ@mail.gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <CAKYAXd8qRfGsQDUNOk4Ob+rXxkpLQ+bHyM5xWiTDMZZGMVU1aQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgD3PyPK0y1rDowANA--.6614S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4xKw18GF17AFy8Cr17Jrb_yoW5JrykpF
	yxJay5Kayqkr1akrZ2ka1ktw4I93yfWrW2grZ8KF4fGa4av3WxWr1vqry09FnIyrWfGw12
	vFWjq347WayDZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uho7NUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gtNGGst08uj8QAA34



在 2026/12/25 09:21, Namjae Jeon 写道:
> On Thu, Dec 24, 2026 at 7:33 PM Ruofan Zhu <zhuzhuzhuzai@gmail.com> wrote:
>>
>> ntfs_index_entries_inconsistent() does not verify that each entry's
>> INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
>> malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
>> can therefore contain a separator or INDEX_ENTRY_END entry without
>> INDEX_ENTRY_NODE, and a leaf block can contain entries with
>> INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
>> block carries a child VCN (such as ntfs_ib_cut_tail(),
>> ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
>> overwrite the trailing 8 bytes of such entries (which may belong to
>> the key or entry header) as a VCN.
>>
>> In addition, ntfs_index_entry_inconsistent() checks key and view-index
>> data bounds against the full ie->length without accounting for the
>> trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
>> whose key or data extends into its trailing VCN can have its payload
>> corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
>> ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
>> key_length or data_length exceeding the allocated entry buffer.
>>
>> Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
>> header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
>> validation and the ntfs_ie_end() break, matching fs/ntfs3's
>> index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
>> ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
>> and view-index data cannot overlap the child VCN.
>>
>> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
>> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
>>
>> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> Applied it to #ntfs-next.
> Baolin, Let me know if you want to add your reviewed-by tag.
> Thanks.

Hi Namjae,
    Yes please, both tags. I tried v3 in QEMU on a few index shapes: a
1000-file directory behaves as before, and an internal block whose END
entry or separator lacks the node flag, or whose separator key runs
into its own VCN, is now rejected when the block is read. The fix works,
and I found nothing else to comment on.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

Thanks,
Baolin.

