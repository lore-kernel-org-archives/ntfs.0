Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803425;
	b=dsCBfYdsaD+y0udX8q1TYGo1jKq2th+UoTCFdwRsL6MZk2jSCwfguo2gzSv3LqBTubOq
	 tMQr1/mdhF/ucG/yUy1tyoy6aVrPgjb3SX1UthGowC6jzCw07zc6cYezc+NTLTC1V7K4N
	 bocoZTrgkY2xWRbaI7tJyP0Tk63thOeOk+m0oYvQEWbWkGXhwoGP9yEpAx75SGv+sZukT
	 sbzd1R5FOd/dnHo6wQfXkC/nWHlGjaQJ6QzwnZpD4w16QkBstKwuZo5vrAMR0mPoi0EL1
	 KnFsNPWVC1ITQzlAgjXEbNJiA8/7aA+47xQh14W6eSJkhkUkK4mRdwfF0padQDWBAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ciXOFht9lkLRKvvLd/jV5DKYmfbtnCUAqU/ENZ4N7Oo=;
	b=ZMnLHTNpRiABvg8BbLcLm0jKwmYJ3r+YmUlplNXFEHFGN97isAO3SWe4r8TzWfeQNUQm
	 7Fa4v96nlwz/1B8/Ybraql5rmsLWHQif+GG4EONo/Ap1qzIr8bYbCiskY8FKSBebPbK4H
	 BABe72YdoEGrvpGiCQm6mqOMiHRNx3INHr/eRuZD/3HDdJgc7/ck5dW31TcwUMDUU6DLI
	 20rinP9bZ4kodDFMT3YeKN6dN4yyO/rhY7yWMXv+hw64BBFl+CvYL66mYCjsddhdNdzNo
	 OoYlHOk+YG+OR9BaGSsFBkgQLKoK9zAgUPxe2pTxkZQ5CisyuZxDCBhdoIpKSRw+krg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M45W1zJU;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC47606A330
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 08:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC47606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M45W1zJU
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso459648a91.2
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 00:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803424; x=1797408224; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ciXOFht9lkLRKvvLd/jV5DKYmfbtnCUAqU/ENZ4N7Oo=;
        b=M45W1zJUKwDRLGFrDuCAOQnn5Tuxg0qpTd24iFFxxu9KNLNM70Mo1cZSlhWBJq5+bp
         A/AT4HGqJ8AL7ORILWGEkxb9FfopfDnewYJ/yXlMzRAMdSgtr4CYZWggMy8Hhzih77fy
         NgUurcVGeLbHpBjpqL48NbHFw9NLHxYPC3IZ2dklp6lDqMM4JswNYVmrAwWUxK8B3s9S
         iDFvwTBcE+aEtB+Bs/MFkQ3ojk7L1AGkrNuG3bBIfezCJCcXZeXD0egacPgeSsyofrOS
         NqjnAYXyZjkneUX0J8U3UOg2+a7hWS057bnpa/YIlMeAqNvPixbkgH9JPg1RFe8dABqo
         AhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803424; x=1797408224;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciXOFht9lkLRKvvLd/jV5DKYmfbtnCUAqU/ENZ4N7Oo=;
        b=fwY1nhD/MlCA7xCQh0BIsmcHAjJv751eWQlFi73JO5BVNfwTkqUFlOIlIGBROsJA5Q
         PtKzCObloSFAdjsRzjVJQILQiZzJLIXKYUqQdp6idIpQl6IK6F/V2r3YLneraHyPwCaN
         0oZrQYUTSKBVaAsRVnYhSdFp34MbXapDcJyUJ5Wac7A/Wr+qMgFZWp3KZ/7AEik2a8fd
         j8Dmq20dQ+wy/D1Pm59+LHZQN/OvbkVYTV6lkbmcO/G+BqZ7shO8zaMghx/0KQQEUgU1
         0a7y8l2ZFD346OtnBb/DAbYHpUOl4zEyu6hTtdRULPYiTkC0Hi+R2TuFBdXoqMBH4BWM
         Lulg==
X-Forwarded-Encrypted: i=1; AL+hErEHK055JJxzQqXEfnUjCeg1wt+GjWPz9VBBgHPrDCpl9J9S41tmtBxaAiaomP9h5SdtkUdU@lists.linux.dev
X-Gm-Message-State: AB4q+uGNNXpWwA4TTu00EOy0WW5h0vN4w5IgJCyBYoIW2VdbM9xgXws2
	5ZnXu47Ou65GBO15f7lUSyU/JHFxNf+qZ8jr8tgZrfCbLnK5zI8h5u9i
X-Gm-Gg: AZFdTZcu+HQqfzToHpjNreP4jUVTTWTYZq1bmNWo+nTxtQzer7q+dtu2CEggOqs5uW/
	McCKqMRqHevWPmUBsWcoAmpjePUIDekVFFV2qx1XJGPqg4WPUYm5pmx/tYf1wQs2i08KoX4eDef
	loZR7sWSdN98GJhOwtpa/6dWx5TWnkh4nO9ezSUGV4T3qJNzCRa2jpNPOpVgOf0hmwYEyTBaBfB
	+xmT3ITOmL/p26jMhNVKLK9STz4dQP2hswsSXWKZ2tLZumKvSRHUSl5SZDGzYDzNkPvBNLqjC/T
	JWIfMCzAwEh1yztMephAVHnwudMU+1fz998MlmMoBY9rsHC8VAuHLtfgMDOpSeaAO7Rp9nD4NFX
	A5iZDqacqiwank19lqAW7MX6Fw3dGaoGJq9bNNIRiFjcbTEmi7GKmhxraW+ClZAt4tvW4pQ5qkU
	FsvfDTCiJdICFCH1gAuAtL+y5Ci8p8Xd30x9ONIbqbK9JCurCXgTMUSeWfQnxxR8DUNIGqt7kJd
	Q0RNXr5lYwOohjzNRcAzqSd/YZknKKC7KYPrxsmM7iG3cg/uERZRawLGYGV74Jh/x0atNMYayAw
	X73LYClDCFxshceu1t/JOwsFSjwln29IdCPGa5bNTX+pIF+dg/iDOw==
X-Received: by 2002:a17:90b:4a91:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3b86f5051eemr2129084a91.29.1796803424088;
        Wed, 09 Dec 2026 00:03:44 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbcf9asm1002479a91.14.2026.12.09.00.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:03:43 -0800 (PST)
Date: Wed, 9 Dec 2026 17:03:39 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v2 14/16] ntfs: trace named stream operations and
 validation
Message-ID: <axkLW1YRTVt_0M1g@hyunchul-PC02>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-15-dand_wu@163.com>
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
In-Reply-To: <20261209023610.1469006-15-dand_wu@163.com>

>  	ntfs_stream_inode_refresh(vi);
> -	return 0;
> +	err = 0;
> +trace_out:
> +	trace_ntfs_stream_validate(ni, err);

Could you emit this event only when validation fails?
Please also do the same for trace_ntfs_mft_map(). 

-- 
Thanks,
Hyunchul
