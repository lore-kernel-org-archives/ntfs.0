Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213771;
	b=GBgdWfCK4m5+Vqsa2C6O1j0c+U0176th8YupqutL4fIsXAVua6nTfMbxsH+neBRqF4WI
	 aB+zPUavotUABUD25Lxv6dc4+GBnFCQPwC5++aM6+dD6nG+8Xz0RM63nET0jO48+ehqRN
	 DjJr6S+CSdkCUUrzuZecH3MLLln0K3P2/D0NgKG5349lEaZrHWxn9GVyTaIsN8c3gfqkL
	 iO5156ujNJgf38ZpKOBS02t2osmZ33ouDdg2x+lnjB91mKijXgIOh9LjnoY1aE0YiBIcR
	 LXlanGXsKt6hivMewfDmOrycDM1VqHhMy/DTpdttXPxWPInlopqyKt4m0Bd2AQ0NxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213771;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=m9q2ojpr5PF+Zv4IqI1yeQGjHXdi3FWqo3xo2My+YAs=;
	b=Tw3LwtUTKkmfRrdqOgaIFEyF3ozmeXXeMyBZYISKZYLB/AUIeSl5aK3IkMfnN4pFLhdv
	 jXKdBjnmUpnti/cZbjH05lfkZr2aeoqMhHKHUs0vg5VxMBQh67PYuD2H1deGfETTbI+7p
	 xPu0hF1bhIk19LeF8/xgrgNAenVGIdOD3GY7goQbyvUojogrXL6VHfVzJCEqUbc/njRIU
	 npa/L+KMZDSgu741rp0pG8fQYT3ocJLGYMZYswEs0AmH3pn2VHnpFZoHk3vOtgj+z84s6
	 0ZgrC+Yx+W5ikDVu1ABN2PGf0MVoRfmAVg4GxrB8y7mJAKKztFwefpeEvMOKp6rdaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hmhDEWTQ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB17606A322
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 12:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hmhDEWTQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=m9q2ojpr5PF+Zv4IqI1yeQGjHXdi3FWqo3xo2My+YAs=;
	b=hmhDEWTQRSPw4/WlqiOeTlnt4FDfjdkhlyCOwOfCwRsUe443rV30Qw/46BzLL2
	jiGQO0F5OZxmU9ZuwW/+ahE6KinPjs7FhPwc+tF4nqcvMHTVtOj7jtFDh/pyEOjd
	OXBHjMRH9MPzZYJxbkAW00+ix6LzXjU3tGD+K74CuvLJU=
Message-ID: <30dc4445-f6f1-48e0-a7a3-b52e5f755992@163.com>
Date: Wed, 2 Dec 2026 20:15:23 +0800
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
Subject: Re: [PATCH v1 01/18] ntfs: add local trace events for file I/O and
 fsync
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <20261201082724.1167008-2-dand_wu@163.com> <aw9_RwwsYq6jUVxu@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <aw9_RwwsYq6jUVxu@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wAH9zjcCxBrJGgvMA--.23992S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy7ArWUAr4kJrW3ZF43ZFb_yoW8XF1rpa
	9rJF43Kr4kXryvgwnYyw13WaySk3s3AFWDuryUWa4aya1DKrn7KrykKryjgF95t390kF1v
	qw4qg3sxCF1DWrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUwNVDUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6h7YcGsQC97kaQAA3-



在 2026/12/2 10:15, Hyunchul Lee 写道:
>>   /*
>>    * ntfs_file_open - called when an inode is about to be opened
>> @@ -307,14 +308,19 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
>>   	LIST_HEAD(attrs);
>>   	bool non_resident, stream;
>>   
>> +	trace_ntfs_file_fsync_enter(ni, start, end, datasync, 0);
> 
> I think the fields should be split instead of the same class for
> enter/exit events. The enter event carries an error field which is zero,
> and the exit event duplicates all fields.
> 
>> +out:
>> +	trace_ntfs_file_fsync_exit(NTFS_I(filp->f_mapping->host), start, end,
>> +				   datasync, ret);
>>   	return ret;
>>   }
>>   
>> +DECLARE_EVENT_CLASS(ntfs_io_class,
>> +	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t count,
>> +		 unsigned int flags),
>> +	TP_ARGS(ni, pos, count, flags),
>> +	TP_STRUCT__entry(
>> +		__field(dev_t, dev)
>> +		__field(u64, ino)
>> +		__field(u32, attr_type)
>> +		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
>> +		__field(loff_t, pos)
>> +		__field(size_t, count)
>> +		__field(unsigned int, flags)
> 
> Please group the 64-bit fields before the 32-bit fields. Since
> dev_t is 32-bit, placing it before ino requires 4-byte padding.
> 
> Please reorder the fields across the event classes to avoid this padding.
> 

Hi Hyunchul,
Thank you for your review.
I'll separate the enter/exit fields and adjust the field ordering across
the event classes.
I'll check and test the changes and send v2 as soon as it's ready.

Thanks,
Dandan

