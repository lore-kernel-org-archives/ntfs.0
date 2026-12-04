Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378954;
	b=FB9+RnjRDbOq2cYti54iOKr12m+xljtc+F+H0sxVCx+oLRbYJD1tHCU8q6i0ah/I/NFn
	 gOJQH1aUtOUbV8v4zeLavVFudlyJ44BgqrqAJV2BCPZpe21IsjEG7UYwYzt4uCcMZoEnI
	 7kTsC/YsstRszLLzDY4J5cY8DM8nApog/cPTvCW1lR/XJJjzqWQ61NGs/M/o6kgpUSb+1
	 HxqD2lSelPm7cWg0C19cwIcBah5PZgHkhLipWhubBvAtTYUx/FNR/J2Rd7wF9R6wEtO6j
	 PN76mJF0DKiFJebOZviHtgJa5dmlPTo+XCcLL5c468SKX4SCOezWcpjY+gRXNJ4Pi9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378954;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pSNuXXrJ6wVg32xViu6R3as5J2g9NOAe67fBu9Gt36E=;
	b=la8gzz8JX1z704dyF/TMT48mcbf1RdNmfB7htwwajq5UA1We9I6rFn2mF5xgq50WuTV2
	 7G7MfoVJM5EIYCmr8n0w8rOI84Hqfl6cnRuPbZ9VUHd8cKrpC5n/ZDnq4sVGE1Qi/pVuQ
	 x0chBl67rJD7IOIecudYIhZdzNgZsdd7JiML+GejadZYGusgDs+aobT2HSQQXyG88VmBS
	 Vx97bXm2Cz59NkQMk4i2neF8GgWonW0uXTVc98iEpaaJCMpcXHpw7NeqZSh0hRNyrVrwp
	 I7qQtIwHcz+9YX/C17MBo6uGYRyJ650yZE8RiV+5rEErdA0wj2tzpOM8n2tvQQvU05Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="B3YSsud/";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C3D606A332
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 10:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C3D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B3YSsud/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=pSNuXXrJ6wVg32xViu6R3as5J2g9NOAe67fBu9Gt36E=;
	b=B3YSsud/l6Xltdgac3o5lVAKYVCRKD5rydQWXygL2EYYOtNcfJSFzvKTMa/AYw
	tYE6/AVaEHo8532yGudASbasQaWD5248iMg8tWj0mTX3yXPh4Q//LXWadgaPAYT3
	NKMAsVOIxulYZIhmf9XPvfaIXP6VQV5GxOpcyHjhBXyQ4=
Received: from [IPV6:2409:8900:1fc7:c434:7504:5cc7:aed1:e845] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P4U7kRJraKqEJw--.7450S2;
	Fri, 04 Dec 2026 18:09:00 +0800 (CST)
Message-ID: <40e8067d-402f-481b-ae42-daa003424c0a@163.com>
Date: Fri, 4 Dec 2026 18:08:59 +0800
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
Subject: Re: [PATCH 3/4] ntfs: zero hole-filled pages above initialized_size
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
 <20261204055442.3619912-3-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261204055442.3619912-3-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3P4U7kRJraKqEJw--.7450S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4kJFyxGrW5urWxuFW5GFg_yoW8Gw4Dpr
	W3uFykCr1Igw1UtanrKrsIyFyIvr95Ka1UWFyrZryxJF93JFn2gFyUKrs5WrW8trZYva97
	ZF4qqFWDJF4FqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2oGLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hzSnWsSkTymNAAA3-



在 2026/12/4 13:54, Hyunchul Lee 写道:
> The sparse, hole-filled full-page path is the only page completion path
> that never calls handle_bounds_compressed_page().
> 
> The omission is exposed when cb_size < PAGE_SIZE: an earlier compression
> block in the same page can fill bytes above initialized_size, and a
> following sparse block then completes the page and marks it Uptodate.
> With initialized_size < i_size, those bytes surface as live data instead
> of zeros when the page is read back.
> 
> Call handle_bounds_compressed_page() on the sparse path as well, so
> that bytes above initialized_size are zeroed before the completed page
> is marked Uptodate.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/compress.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index eb2538b4c713..b3fb72761c6b 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -709,6 +709,8 @@ int ntfs_read_compressed_block(struct folio *folio)
>   			page = pages[cur_page];
>   			if (page) {
>   				memzero_page(page, cur_ofs, PAGE_SIZE - cur_ofs);
> +				handle_bounds_compressed_page(page, i_size,
> +							      initialized_size);
>   				SetPageUptodate(page);
>   				unlock_page(page);
>   				if (cur_page == xpage)

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

