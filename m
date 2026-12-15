Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298271;
	b=45CSQDB7HZtnkJP9vuJbMAJeAXiJ6lBduyxUAEpNP/NfDvN9qh/Bt7yx2oiRjSvCbWAV
	 ydmz9NNEaCw/3dRTXi6avIcl3MLXnGFEM1FHSc3FXawsgPpyX9v+QzjuPfFUX0Knn6U98
	 NKY3vGVumDP9D5Gi0tYz5rfJ/LLz7VbYjPO682ti7PEmxxZA78uW2emw9VpVVb0rvTdLq
	 9eZHE5hP66bJXXZandbfqm/ywxwVoyXe6YVknsPz9lESdbkA/igEFq8R4aGFPytXzA4wJ
	 +yiBWYW85zvJZANlyEAYibBLvEUPNzka+LTplz/2ZryKn3ap716oPQakUp667vhtnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298271;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=SgR0hsGjXz5Je7fCcU9wlDde16dKlaDcZu4VMLUad7o=;
	b=jzsBp6qtUKRH7KWi2QuMnfR/rIRh584IPn+MWKDfSKT+L4/GVTeVHz68MWdkQJcGA048
	 /kIXPOAtVLc5M+oBeorhP7taZeVLw7pQRFEPbBgKh6xEsqyGgp7LduJTL7G2ISL21Otmx
	 7L5TBfP5Cjw+phxzFUGkv/NARhC/s0souNNUyLKCIbWOlQqDRy5tZrDG/To+bzzkgseP4
	 Ib4ECyM1Nc6Nr8sF/k/Y8TrgcL58MMQj8IqVIiu8Z5INCZ/bRGYYweu8oPpDGqL477Thj
	 jgXbncRlWpGFPCWftaDyUouovOy2FAr6LFUlboxzGMWfvQkbMcbKKKk+J2mgHPRwV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="OewP/YvN";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6D9606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OewP/YvN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=SgR0hsGjXz5Je7fCcU9wlDde16dKlaDcZu4VMLUad7o=;
	b=OewP/YvNh1h5Hun6QTu/Db8JcXehYUWeQOp1KKN4gFJUKqJk/b4wloOBZbnR0s
	qrwCmMYQ7DsVOiX4dWSlEdqlW8KT1siZ4dCFJQVtCchv5LKQ1x3h+n6gUpFHf0CL
	M3x+n+W+IFqrAWFCLmOGQKNvcCPh7B/7rZo0Qp5LXJP7c=
Received: from [IPV6:2409:8900:1e87:de41:c08:e3cb:b9c0:d79e] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3Py5HmCBrSUNROw--.39932S2;
	Tue, 15 Dec 2026 09:30:49 +0800 (CST)
Message-ID: <89a06c5a-cf6c-405c-9d2a-32b84a8412ca@163.com>
Date: Tue, 15 Dec 2026 09:30:47 +0800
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
Subject: Re: [PATCH v2 0/9] ntfs: add large folio support for ordinary files
To: Ernest Borowski <ernest.borowski.git@proton.me>, baolin.liu@linux.dev
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, ntfs@lists.linux.dev,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
 <179729762640.1327242.1379901258067870064.b4-reply@b4>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179729762640.1327242.1379901258067870064.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3Py5HmCBrSUNROw--.39932S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr15CFyDZw1UWFWkAFy3XFb_yoWDtrg_ua
	yj9ry3Jr45Xw1jkF47KF48Jr4rKryFqas5Gr98W39a9ryfAa1Uu395KF9xZ3s3ZFyktF17
	tF4UJ39Y9rnrujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUj0ztUUUUUU==
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Qkb5WsgmEmdOAAA3h



在 2026/12/15 09:20, Ernest Borowski 写道:
> Hi Baolin,
> 
> Thanks for basing v2 on ntfs-next and for dropping the patches that
> duplicate mine. v2 conflicts with my two series in two places:
> 
> - Your patch 7 and patch 3 of compress v4 both change
>    ntfs_read_compressed_block(), in two hunks.
> - Your patch 5 conflicts with patch 18 of delalloc v10 in the cluster
>    accounting in attrib.c, lcnalloc.c, mft.c, super.c and volume.h, and
>    with patch 5 of delalloc v10 in lcnalloc.c.
> 
> Both are on the list now:
> 
> https://lore.kernel.org/all/20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me/
> https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
> 
> Whichever lands second has to be rebased; I am happy to do it for mine.
> 
> Thanks,
> Ernest

Hi Ernest,
    Thanks for your note.
    I agree that whichever series lands first, the other should be
rebased against the latest ntfs-next to resolve the conflicts and
resubmitted.
    Please go ahead with review and merging of your two series.

Thanks,
Baolin

