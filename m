Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598991;
	b=V32G9B99FvvvNrGINvgJfsrFD9nCnSISKKLrbt2p13/gG+saoFaFk4DcLWrF2E0WIlSB
	 vHrfYl/EVsmeQ0NEjm1Xt/jjQIBsV+k+WUSZRfyIEvxGpe1DAf9ihU7xaLD6CymvajSbC
	 OHI6Qb5a1+EchO2ioj6Ryz/dKJE64kTq4YHqqWzpcQssbbCZKRcOZ39c3qDCK928kLuz/
	 Jai++oyE90ZOFHTMdqyWibP0etT/V5UywuoaTWgeszNwf1CpqsrJdKmSr4AxLiMJBUXCi
	 QsdWXWem4GTqb5DNA9SHBC5bGtQfBVmkrGo7Oq49tGUPxTGkZczKnmTAHOt7STSn4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598991;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=blnQuBnBS251tlXJi7pNnYH6zjn2UsrFuBGKUkjBguo=;
	b=xDZgWRy2SV9ER5ly76RvS83acGihbYCdo513WAK/GJMEuNWnArP+yY53AWoOvL4yP8P7
	 HtzhrDmvpCQygZMF66vWrFAtt0kP9skjSU9fc/96JTQYDAeBu/Ey5+TaGqYENAFxfkst3
	 c7dSyvdb/DbLAxSx9kRYX9TjwTAmOuWTyvVOZPdYFt54esigmQmKko4O4ceyBIMW/HLoz
	 YgpGsxV9KhCraz7WBLXBA+J2TgT8uyBS0v9Q16ta3spCZ+RiN1dXXPVHROsE0LVkgfbdY
	 9ox9a62xljO094PtYecMINqmnLQ12K6NJwWkLwxH5S/uf+RCUuBwJDrGnlghUGTIziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vokgutna;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538A6606A6A8;
	Fri, 18 Dec 2026 13:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538A6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vokgutna
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=blnQuBnBS251tlXJi7pNnYH6zjn2UsrFuBGKUkjBguo=;
	b=Vokgutnas9YKF36jonvwv29KhtF7TZ0zn0A2CzDJsSQjMCWhzrC/0PqV/d8cby
	bUK9hovIDg/sEUlJ95XHCixkoqNJ0Hht5t9DlRYx2ZwueaVSbeU/2YPS8aJupLvH
	4Uwow3SRA3MuDICYUHVBn3uFLUGkJ2zV7CXyQg/Uvka4k=
Received: from [IPV6:2409:8951:5e1a:701:3fcf:3aae:9640:4cbe] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX1pD_LiVru8NfMg--.21146S2;
	Fri, 18 Dec 2026 21:02:55 +0800 (CST)
Message-ID: <d3ad237d-4d5f-43c7-b283-b007b56cd15b@163.com>
Date: Fri, 18 Dec 2026 21:02:55 +0800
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
Subject: Re: [PATCH] ntfs: remove unused ntfs_pidx_to_cluster()
To: sashiko-reviews@lists.linux.dev, Kyungjae Lee <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261217145211.213495-1-holyting07@gmail.com>
 <20261218115541.390088-1-holyting07@gmail.com>
 <sashiko-outbox-277533@kernel.org>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <sashiko-outbox-277533@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgCX1pD_LiVru8NfMg--.21146S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw48GFWUWw4kXr1rAF1xuFg_yoW8ur4UpF
	n2yF13Ga1UXr9FgrZrKr4DZ34fC3yxG3yDJw1Utw1xCanYqrn2qFnFq34S9r1xKay8J3yD
	JF4Uu34Ygw1rZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pKQ6HiUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6R-uuWslLv88ngAA3c



在 2026/12/18 20:01, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ntfs: removing ntfs_pidx_to_cluster() breaks fs/ntfs/inode.c
>    build
> --
> 
> commit 24a3a6da881fa2355ecac2d582982fb8827ed4ff
> Author: Kyungjae Lee <holyting07@gmail.com>
> 
> ntfs: remove unused ntfs_pidx_to_cluster()
> 
> This commit removes the ntfs_pidx_to_cluster() helper from fs/ntfs/ntfs.h.
> 
>> diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
>> index f33df986f5eea..6de2bdc22f25b 100644
>> --- a/fs/ntfs/ntfs.h
>> +++ b/fs/ntfs/ntfs.h
>> @@ -134,13 +134,6 @@ static inline u64 ntfs_mft_no_to_poff(const struct ntfs_volume *vol,
>>   	return ((u64)mft_no << vol->mft_record_size_bits) & ~PAGE_MASK;
>>   }
>>   
>> -/* Convert folio index to cluster number. */
>> -static inline u64 ntfs_pidx_to_cluster(const struct ntfs_volume *vol,
>> -		pgoff_t idx)
>> -{
>> -	return ((u64)idx << PAGE_SHIFT) >> vol->cluster_size_bits;
>> -}
>> -
>>   /* Convert cluster number to folio index. */
>>   static inline pgoff_t ntfs_cluster_to_pidx(const struct ntfs_volume *vol,
>>   		u64 clu)
> 
> [Severity: High]
> Does removing ntfs_pidx_to_cluster() break the build?
> 
> __ntfs_inode_non_resident_attr_pwrite() in fs/ntfs/inode.c still calls
> ntfs_pidx_to_cluster(), because commit "ntfs: fix bio sector and length for
> unaligned synchronous attribute writes" is not in this tree.  With
> CONFIG_NTFS_FS enabled, fs/ntfs/inode.c fails to compile.  That prerequisite
> commit needs to precede this change.
> 

Hi Kyungjae,
    Thanks for the patch.
    This one is a false positive.  The patch is based on ntfs-next, where
that commit, d09d4ebdcab9, is the current HEAD, and the index line of
fs/ntfs/ntfs.h in the diff (f33df986f5ee) matches that tree.  On it
ntfs_pidx_to_cluster() has no users left, so the build is fine.  It
only breaks on trees that do not have d09d4ebdcab9 yet, such as 7.4-rc4.

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

