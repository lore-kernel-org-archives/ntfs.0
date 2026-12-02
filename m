Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177773;
	b=ULXS4momigZ3Hj6gcIQGPQfJPdcePyvBH2QHYw2eiQdZg6cG/2SF+v6TwzfA37FxLbsc
	 rXzU39EokajA0IQoquuowd3bLeIVxJAk8b3BUI2loorZGMm6yJ1En262tBUDu3AH4mvoS
	 2MVOkv+/SasA0l8sTX+Yh4RuDHsQo1dErERCwoJqT09ELkc7FMVe/dXxqZKlwon+5Mmaq
	 lhMP86USLD3EtLOHGsEsLvNykJxQtf1K1q4PyZNDdDTQgJdLEpMQPC1vGtyBbYEJoF53l
	 rOPmA2iQ5IlpX0H7cbyXY4eKop8ZInY6BuS/uO4SYSBKMP9hkMi1pLocRfuh6b6L+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x3esOcuXwAv6Ys/fwx2RY8pKN8g0nu4S4j9enmi54Aw=;
	b=yB7OyVRxcIcRfnakFBESHVWOOsFa1o/vKGNg3qaRGzH8Psu5HQG9kwGVDWlgsBpFrGso
	 xyPnpNiIzE7a6pK8Mi6GC4TxMPQ8Qksh5t72LNVDdTFxyuh0lLPA40p9Y58+ewWHNBkpT
	 a8TNCtapXhT3GRkAVRcCl9T0mQg0tLqmIlRwPjM1rCvLcuMjStkWs8p0SF7OIJL32fjK7
	 7txDxly1ioegVZbmnvtzy/QUu8UnQzOVeBWqoRqWSXezAVZqmiymvfLzv27EmDjZ266Ks
	 tNwfX66QP9156zg/a/nM9EY+cOokcNHZ/GuFZNFXYiDHg0XQPbLmFMDK15XTZTB+lKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYjvXSzU;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074A5606A31A
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 02:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYjvXSzU
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so5828531a91.0
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 18:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796177772; x=1796782572; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3esOcuXwAv6Ys/fwx2RY8pKN8g0nu4S4j9enmi54Aw=;
        b=qYjvXSzUsMJmJAhaoByQv6alKF6HeAeTACwktXIt6gZ+vN0gZ0XOiJJ0d6+OLcjcAV
         YuqKkY8NduEe27m4D7JOECCjp/+lKyknvN5Q74Qse/n6f7788Ps2Hns7UuGu4ATpZscy
         VEsOeYmjjIEw7VF87vEHZGSvFobMn1pvdHKbip1/R0Pme+MoHQDziAnHmqdDHoLm5C7i
         YHdQeH7NrFusS59dCY7HzX4X9/MW/J/LcncVSfJXP0Wj9oPnn1k6KC73oyujRcXubnz8
         8FUG9i+9O+UWlgv/76uTlX01vpdD64ibrhG5Go1jFfK7lcriGOQxiVUV2s9k9dLeAGAd
         rBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177772; x=1796782572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3esOcuXwAv6Ys/fwx2RY8pKN8g0nu4S4j9enmi54Aw=;
        b=2Ur5imtcp1zVqUYBJj6kBhlUTPQVPB7cZ6uErniCM/P8JkuZSVT/X/T7ZfQd3iMSqP
         iTQcZzWDKGfMDUsqLMPAXuVrYPej7KS8FKdW0AYDVR3xZeL6+QV4NSvR0PqFc3tBl5pw
         66v9+vlG3XECP85weXYeDdhYaKN94KYv9OQtu5a5x1BdUZu4KvvpEBuJ2KH1B3zrPk2R
         e3CLBdX08Adhxcmit8PrmgkFmfphvaY3cFDEs7Po4JArrJONNj/hbYNyqIfpWtJe8UeT
         XHgVtiEQWfqGAweWrZv9rkO4P7sZyprSL4C11EHkLWvUEQNkpv012o9RS30XhrIaut5e
         Qjqw==
X-Forwarded-Encrypted: i=1; AL+hErHJQV13BXehccYwCrMZFWWzWHAmPJhdnFbMg+JAtCUwbcjZZySre78J5hNEz3wCMBrRAX7u@lists.linux.dev
X-Gm-Message-State: APuU4Z+W3ptu7cXYSb4gYLyisf5k0yjVWamOiKUSKyV1kc7MIvxi+oz0
	zIH1mp0ZpFYgG1cUwL+oHlmtXxZuaXhDKC8Odrw0kWlbV+h+c/PRjOqV
X-Gm-Gg: AZFdTZf2cRCQ52zQrnSlYUZ+lcda57+NhqrhNtEWAZ5Xh3aF1P+Nhf2nQ2Ng3r8xxx7
	tZ0rg/SjnpKXnIike+oQ6EC48jYmtVvxxAFGSE3eW48UNIqsqlrrKQKheWSI3+6PShYcQqd1zm4
	/Oc9i89tKe6DqhnMpkuWFU3W0AAHc8uh4DjViF9RTKZ9eID7GqTHZWuoosZFh4ffL4oMh/97Mx6
	LQi6hn3gicnxaS4Cv6/lOlynTLOAatX+/LeB6nhV0cINVFAo/spzHBfrwA2RJ+4AHC4a3/6DG5Y
	BIjen+YNfAyVhM1ZrBziiFUbBOMuE/xhxmKpgOUS4NBF4kyoorie4s+45oH6eXDq9+QJYYh4bgQ
	L7UIiFOTo8TivbhozbNf/KxLnbY3Cr6MD+uND79BV1kpuBD6331fVYY88+4mVUmG5x8MlJfvDp0
	Nx1LQiA6H5n+dHLzN+3e8DaodWDDzDcrOYNht9m/GYN66JuTp2rsRVuw/z3i594clFdqiIIewjV
	OSvdqHyoHJ3CrnR3UW97E00iPPDMlquHVlRxtXmlx1xP0j78OosYfJZwPef5ZXvaNzwWz5gWl65
	LpcKUO4ucPDCsmAr9g==
X-Received: by 2002:a17:90b:4e83:b0:3b3:ff70:4d06 with SMTP id 98e67ed59e1d1-3b41c9b324emr37664929a91.16.1796177772223;
        Tue, 01 Dec 2026 18:16:12 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm23761956a91.1.2026.12.01.18.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:16:10 -0800 (PST)
Date: Wed, 2 Dec 2026 11:16:08 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v1 10/18] ntfs: trace cluster mapping and mapping-pair
 updates
Message-ID: <aw9_aFkZCeYyscr2@hyunchul-PC02>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <20261201082724.1167008-11-dand_wu@163.com>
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
In-Reply-To: <20261201082724.1167008-11-dand_wu@163.com>

> +trace_out:
> +	trace_ntfs_attr_map_cluster(ni, vcn_start, max_clu_count,
> +				    err ? LCN_ENOENT : *lcn_start,
> +				    err ? 0 : *lcn_count,
> +				    !err && *balloc, err);

Please avoid deriving and derefencing the values at the trace call site.
The event can accept the values and derive them.

    __entry->lcn = error ? LCN_ENOENT : *lcn;

Please apply this to the other patches as well.

-- 
Thanks,
Hyunchul
