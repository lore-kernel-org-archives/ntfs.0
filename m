Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214045;
	b=j2rjDbVvs448J411jdzEXGfQhrCHuobNNXZ/VenDzPptc9l+fyFWgBDh5o2w/BuOh0p7
	 A1z1FSv29soCrTTcLBebceGBAIXmvwJjnCwRn2tTXsenbGAwtVCdbdWTapP0RJDxbdTsp
	 jhBjbf5laqpyCaeyfSA1onUA4TU0NmFJnTxvPt38L9GAd6whJP0ceP+bXDRfDZWW3904L
	 XXOeQuhZmkppZ/0pzc63Q2DyG3FDe/0R+ZnPBRGw7h3UHRVWe48S+UyP+JPcY7OxkTgdI
	 wg1zy2XTv70P5PmliWarymju7nWPNwc0bhZ/4+ghfLxwYgOgDGAdrjaVmn23zdr2u+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214045;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=G75xnPasK7UFmKrX10U+z9+56/ptUFUVs6aAJJ0GLbs=;
	b=mlwEACkwiTyqsGXd547raCUeSAd+U5pDeF3isu6aKQEpoNZuOwttsPeph5mEJAH3OuuV
	 EqdjHK52SBLbSwRu8iRREbK70zzP8/ErDrRXZIzMtSI4oI2duwLeyqVQgJ5TIetHqXejn
	 H67rMhKWsQ/YcNT5LokEcFW1FzGfvFbxvSd0PrGqXvAbyM3cOeDawkk7oGAsNmJo2Nt3v
	 0DjCvHnZTdHyqAXI2LjVFk867pF3GTPSVZ934Jq1Yu9iyGCtm0nXeT2525umQCgm4Q1aq
	 UzQJl3gR0amayGH9n4TTs9ZMYEyTAJ9mU98e9ZYsaVvnXVoMDZipMDkdrja7LemlC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NxzbmQ+b;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA939606A334
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 12:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA939606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NxzbmQ+b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=G75xnPasK7UFmKrX10U+z9+56/ptUFUVs6aAJJ0GLbs=;
	b=NxzbmQ+bAtbTOxYOdokIZXxSCDU/m9a5RMKvhuu/OGFxzexse4kgFIi/z5qDHO
	Y4YmPN9PCDTn09P6e/btx82dzq3OMXnzf1VxYtW4vt2sfFpp7wuQtBWG9TBgvGPc
	bPejuh13z7jdGJnb6rw4YRip4rYOAhtf4vtsDCozeg8sM=
Message-ID: <c106ae24-7391-4ea1-bbf1-c7a312fc5b6d@163.com>
Date: Wed, 2 Dec 2026 20:20:20 +0800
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
Subject: Re: [PATCH v1 10/18] ntfs: trace cluster mapping and mapping-pair
 updates
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <20261201082724.1167008-11-dand_wu@163.com> <aw9_aFkZCeYyscr2@hyunchul-PC02>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <aw9_aFkZCeYyscr2@hyunchul-PC02>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3Rx4FDRBrNaIrMA--.1099S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrWFyrWw1rArWkKF48ur1UAwb_yoWxWrX_X3
	4DW34kJw15Aws0y3ZIyr1j9rW7KFsru34DXrn7ArWaya47KrZ8Wr1kCrsa9wsaq395AF1a
	yrn3Ww1Skw4agjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUtEf5UUUUU==
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QYjumsQDQYaBgAA3a



在 2026/12/2 10:16, Hyunchul Lee 写道:
>> +trace_out:
>> +	trace_ntfs_attr_map_cluster(ni, vcn_start, max_clu_count,
>> +				    err ? LCN_ENOENT : *lcn_start,
>> +				    err ? 0 : *lcn_count,
>> +				    !err && *balloc, err);
> 
> Please avoid deriving and derefencing the values at the trace call site.
> The event can accept the values and derive them.
> 
>      __entry->lcn = error ? LCN_ENOENT : *lcn;
> 
> Please apply this to the other patches as well.
> 

Hi Hyunchul,

Thanks for the suggestion.
I'll move the value derivation into the event definitions and
check the other patches for similar cases.
I'll test the updated series before posting v2.

Thanks,
Dandan

