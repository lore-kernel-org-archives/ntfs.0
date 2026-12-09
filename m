Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779325;
	b=nLhwUYEK6Qmbi4M5BLtVgjwtu4HSLnbCDzTlC/xhBif4fOCuMZcwm0bdUmh3jd0TP8vQ
	 5UNbH5ywDrzqGFcNNMdLDJfJW31qls3SFxsGMyCPrjxv6/s5CZXbWs1w494wt8sZvnSBr
	 W892K1D7yk5zeh54H0XeRKej9nCpjFqOxRKvFOKcKvRDSEA5CTc3Stql9RL+/Wu5x/Dzv
	 Bi8yupF03fcIJsxDxgwLnzyyIeGiSqsIjv/M9kB7MV5AnsIfRX2iDSr+klqPe1BiDMFbX
	 eStAAYiu/NKLMtvLLzKyYFL5mmmZa4x06K9FRP16jfRvYffU/60m3WtjWCMUHUgx8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uzGlt4ALUcM/hVyra2NxdexAA3PR7ff9jpeSZHpjmGE=;
	b=XOZG56kJzn9LDwPowpdbDT7ERh5ggA2GvRpDHHhPjk3nXilJlqReaXtJBGx2jDAVZ4zH
	 1OoWHGxFZ2GkIIzrgr+JAk8M3Bc1UrW3KPIKOU2SMALzqTJ+IDMalJTCOLBxyPiQBDT9q
	 S6XWCPCKAcOWziyyA2e08KqAwT8bKyvzAI/xbnLAxlGpJI9QHink2IgUal9qatptY7b5v
	 S+SxWMCXcVuujKWAPb1KkU0CxcieKsItn2NvZPqy1X59+La+t8VSgmz0Q9S0bgrAV9ZPh
	 CQVBRC8PCyJGj1zmOwuMblPYyhDbp7huPvwhyAiab22xQmOgnMgOQvX46nFnTjiDScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaQWqZh8;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A543C606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 01:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A543C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaQWqZh8
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so292500a91.0
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 17:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796779324; x=1797384124; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzGlt4ALUcM/hVyra2NxdexAA3PR7ff9jpeSZHpjmGE=;
        b=PaQWqZh8yMz+Js/uO5lxcsBKxo1RgJN6+6EfPsoIgtvscm4Y0M8S0zMSJtm2hmbbSi
         ZNi2sMtCwKBGscTjoO6qI2ZGNFMKIvogkDQTekNP0jEL6nJpVL/O8K1jGcRk7x3/sxOt
         xDFgfBD5QC5KgpgTOc2UpuLCHIFYcILHxSIhb14uoTn1sr+S405DrbRUhHLkC/MwYIws
         Egx2093iLy1BCF45OgzzBRQKmcqvOfx9q2EmvgQdzonk7H7YKRhnWj/Iurmy7mTLfE+W
         HkbKhH2ViAbk5SFUt4lYwbE0JJM4cONwu6B5PHm+qAH+ZxhgT9eVj4b5PAlTRYtuSjDm
         mMjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796779324; x=1797384124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzGlt4ALUcM/hVyra2NxdexAA3PR7ff9jpeSZHpjmGE=;
        b=IRUYkpqbHhnB+s7VBgSrDVAmqljibe4QtPOkrBkQMkNV2mqgz0DJIYQ7mSmssDQH7X
         mYFJLHiPEpCdq8Wpc9eK6eayeqzoxHZZiMM5hJat6B8BhgLE6W3LOj28jI8kSJTlKKZM
         5zxB7yMiJhMa9QB+TOw4dkinUEifgsGlN9iQA0zabfyJpVbD3nztxp4xis5S6z93WOqH
         Mp4z7CJqZeNZBcKdIlK3Kv3ey7Yu0LCzWicD6bObmw3BZCjJDd+rnFVpnzBUkZuzTbl9
         YMAmUC08P7oFhK4cDFPAAZ6lO+W+0GlY8Xfnbtw1Fdg/WsdrL/vM6GZwgIQRKGDwR+Ti
         KK/w==
X-Forwarded-Encrypted: i=1; AL+hErHEq4/lRhvM6u5WC7TgtLQdOL0HjVn0R4ygHZ3/acwb/53haV0QQF9nProGGlJgQUPorjRs@lists.linux.dev
X-Gm-Message-State: AB4q+uHpkCbma9Vg86YoBz2c1xfdRRny05xarVZ6vVXQfUAphhRsZUcb
	jiMnUGPD78l46wbU8bMpMpCCnHetd2SD/JHc0HYCPX1ReqNCoOIg8j0J
X-Gm-Gg: AZFdTZfG/ayN5XAjT47VyeAHBZf14u4Whsrbl0B+lG1Uxuh2H/OZ6Pef8NEHggKG/k/
	DlRjnjI0BPGO2BvtzN4MjVfmKcbuG2vNqAdFHVZUK+iPiZArqthbZdNm256eyzEDDEPyAvfJL3z
	KiusHxJrLjD1uaJ1v8rzkE74g+GrFbZrrZZAs42L23p2ysD+FG3XGUWJ6iNEmCOOsC1sgV5uVkE
	PwP/DsOtFafq6r++6ZDzPsRov0bCiHksVJSaFZMrHkiXwdCat0wCSqgM+/5vmrtI/UereBclfmH
	L9FGWdeG+UVCuaEdHFQH2dlmDMbKeus1n9SD6I4cARit6jcSx7A+I+KWjNoTn5QJii7x0TkNY3R
	nnmUKH32Ed+bUksJ2YQS3tqspgsaxKSoENp7AL80PvDYiGf70W66OpBjZae5DcOKgeaL0e/pNF9
	UPqO1YjGevzYfEP9qXLRWNVViNBxxc1GSPE7MXmo8McZOj2LLjWT1B2ry557qr3lZ79ajFXvoX7
	0K9DFZ8YaF38ub4cacJaYrFZE0LvQC1S6F7e5f/LC/VHhHq2YRIkHvRQWnJjaZMKfG4U/891iFl
	oB2CS7Y6ukxu7o97FGMImJvYuB0pQcY0RriqgalA64xJGwvoYB38Og==
X-Received: by 2002:a17:90b:3905:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3b86f38cab4mr1359381a91.28.1796779323997;
        Tue, 08 Dec 2026 17:22:03 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8732e270esm422654a91.2.2026.12.08.17.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:22:03 -0800 (PST)
Date: Wed, 9 Dec 2026 10:22:01 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev
Subject: Re: [PATCH v2] ntfs: reject update sequence arrays ending at the
 record boundary
Message-ID: <axitObCAjnqZbzhT@hyunchul-PC02>
References: <179653694340.214440.17561939068271018302@skku.edu>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179653694340.214440.17561939068271018302@skku.edu>

On Sun, Dec 06, 2026 at 05:03:45PM +0900, Kyuwon Cho wrote:
> post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, then
> accept an update sequence array whose last element ends exactly at the
> record boundary. Their loops advance the USA pointer before each access, so
> the final read or write starts at the first byte beyond the record.
> 
> Reject the equality case in both paths so every update sequence entry
> starts within the record.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Please reword the subject as suggested in the Sashiko review.

Other than that, it looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

-- 
Thanks,
Hyunchul
