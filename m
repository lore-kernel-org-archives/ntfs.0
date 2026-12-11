Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968339;
	b=C2Jl6yhmpW5smHdUiBYf/8ZxPYLq2MD7T5En4qRYwxbI002Y/EUVhopTVgOEGifM38aC
	 d7o9Cc5LOKR4rhTXmKhsPbBXqGASqAN3aUiANTUlHH9A3cOtQBRBCgKKePzp+IoeF7tqh
	 2gl+p96Hd88NIYr/7dgy8Une91UmE86Fk1iC4aEFpPGizRMkW9UsaqgtUGpo941tpod48
	 vfhLVzi8X8KLjU8SmWsy+ml68wEGPkuR5aBz+ACcE4mrnW6u6FRr3WIlo3tfDF4SnnRHo
	 Fpmliyq6P8nRe5f/3Aoymj9Atna0Mn+22niZRwEW1iEdulVCvSpiaU6cJv2j0rW808g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jApccuAtszb8bRdsY2cKNey0uyzyRN9tcprsGiJzWHs=;
	b=JvZT1lo8CKbejbn9r/+RtBDxyy1nmc8GmtV52dLk+tiZL7Nqp8GMFFwXTAp89aa2OTcG
	 /jcLNDVWLzXbAYHVAG1jojg5umciuG3pW+027j5wwot3xASgIngchVXwhsuwv0XG8IXZA
	 cdyQjdBr6Xr2/x8ZLwxW1tpqtffYnsiZxxRB244Sd865py2VAbwRVBqUSxsOcfmjhSROc
	 CPoLkfs3MCfVeajvGOLrLEZ9Ch8pyVV37hJwNdKbLL11xEVcZqKCsDPWnxvssqqoJrnoU
	 H686AICR6OGQwS4cg/HXo730EBeJ4s/t1bkSjILRy1H7HCv8qdY96aKNkq299pR4ExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsPzM6oB;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469B6606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 05:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsPzM6oB
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so360806eec.1
        for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 21:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968338; x=1797573138; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jApccuAtszb8bRdsY2cKNey0uyzyRN9tcprsGiJzWHs=;
        b=TsPzM6oBe3jRDkWVH98BqfqRHwADW7Sa+uBGi69YKMulOt8JVmdu1hN2u43Aph4Gp8
         EMFJJsn5ZQtxkTxaI1ZDNarCjkibEgFptr5gwdjkjV2muTfh0cHRlV7pfk6VtRYWYuUm
         EvXHTG2t2lRxmRmhREmARR54wbqcdqnc1vGyh6K8DT14cZU+hio3FXkls6BfuXA6uZkM
         8ebX/y2c4Xsh5TD3R8yC0+WJK1Cqc7YC7iIgmby63/q+o3ej1mgf/+MP9e09+IXuFeNb
         t0eza9amgTSJjGdZpzLEtaEgXmAdVdkdOfyJx9e4FubCfK81Ej0+E22n886nihHxbqo9
         ciHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968338; x=1797573138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jApccuAtszb8bRdsY2cKNey0uyzyRN9tcprsGiJzWHs=;
        b=DsEy4kw6UP+gHokJ31egL5Itsk5cyHHrB0D5LPH0dQ2J0qpS8rAPhlBHb6LyAUEf75
         bwCQzavuwtU8Xyj55c0T3UtMmZ7o+wYlJOMhcs1Jja+YZ1Xp2Ek3TtspdMAjaAkyK1sY
         8xyTaxF48bn4DqwwIqs6e4Hx2TZf4zj2X1RCKN/UMfiCpKzcbFxbXMQtSXhyTtZZF0LC
         xmiLpqTzqPrNlWUAm+eDQMPVDK1/Qx7qvs9w2V5w6SflaJA2UBIgxbdLa9BkYlDTZfzX
         S0jf32W5wQG7svJq5+xcvNJvosRMoPg4O6Q7SRZ+6ICyFjCATFWfljrG6fbWxIUsWVki
         kJSw==
X-Forwarded-Encrypted: i=1; AL+hErELi842ZdQSTywn/b4ZuEM7Tl8lqCZBCzFQYXBuhK6P+kpqt+rrOJ1dvX8n6BD5BfYujwzn@lists.linux.dev
X-Gm-Message-State: AB4q+uHLpZZvc6oAg3okfxGETB/dPZmmyUbSp0JmT660XhFdRo2S6K3K
	8D4jcnqmce5XXmncIAFf6aBX8QzOXHVy/Tbcc14/OCoxqzWBBU0XCeyDkksCWheg
X-Gm-Gg: AZFdTZcbw/K2OufsLWqGw1MS50dn9DoG19UaFWhLj3BxxiDbZ81yZNZaNmDvJC3IN3Q
	A+dolHZznmoH1nEXBmyVWW92Jty2KJ7IrzMrkpv4nyh92L98uEW0HmvfL5bvdlIlHorZhWlAJk+
	nPqCNJIUG2QRt3qf1TgbLTeniQgCFnCliD5es+Y2TPR0c3r4LIozDacd86h6gPcXv1CyctMcem9
	IGTUs/nr2unbAQ9+HNDlzqiZVp0M4+VvKRfi0RJHdCOgMq06t2PUlWuuin0FJf34ebHRLlZni8X
	Ty8/rdCSJRnDWJhQkmJECOz6XEtHRSh6hdgEbDQWfQ0i1g7YY2hjBRj8A8CtEXsNJEZyt6MG1m6
	/RoIhaeYn/WfQS6GFK5jNe3VaUbCWgQnnu/VeUKo5BPrgg7NzqbdyyepMW1tSMsBAzPJFo3QggV
	ujHvj7eLstPTq4Xe7UJ6Scw5aLhIMPoMDRM0NAmi8UVUaeOBz+8LuxQPPEkIblwXQ19mkgUMjlj
	8J2Qe6XxpyICh6Ik7lI8Le9T0xJgkI9qBM0A/he13w+GrZYqd6+jnvqgMlCXD3c7byvc3QXp250
	WPSXA5K5nyzSK7AaLVFifxnR/8lTpu8Z/rMQBKLTbdkICV6l/QFKhs0=
X-Received: by 2002:a05:7300:640a:b0:386:119b:731c with SMTP id 5a478bee46e88-389e369e73cmr1638509eec.35.1796968338272;
        Thu, 10 Dec 2026 21:52:18 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776a346sm2418401eec.14.2026.12.10.21.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:52:17 -0800 (PST)
Date: Fri, 11 Dec 2026 14:52:14 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 5/5] ntfs: keep the old compression block until the new
 one is in place
Message-ID: <axuPjhwroYAeYTBy@hyunchul-PC02>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-5-e47c6b90a93d@proton.me>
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
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-5-e47c6b90a93d@proton.me>

Hi Ernest,

> +
> +	old_count = ni->runlist.count;
> +	old_rl = kvmemdup(ni->runlist.rl, old_count * sizeof(*old_rl),
> +			  GFP_NOFS);
> +	if (!old_rl) {
> +		err = -ENOMEM;
> +		goto unlock;
> +	}
> +
> +	for (cnt = 0; ni->runlist.rl[cnt].length; cnt++)
> +		;
> +	rl = ntfs_rl_punch_hole(ni->runlist.rl, cnt + 1, vcn, len, &punch_rl,
> +				&new_count);

Could you introduce a variant of ntfs_rl_punch_hole that leaves the input
to the caller? This would eliminate the need to duplicate ni->runlist as
old_rl by kvmemdup(). 

The cnt loop can also be dropped, because ntfs_rl_punch_hole() validate
it, and this function reuse old_count to restore runlist.

And we can extract this into a helper and use the helper in
ntfs_non_resident_attr_punch_hole().

-- 
Thanks,
Hyunchul
