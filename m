Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803052;
	b=Qu41EQ7ZjJBPM+MQHwJj4bpRVQKDH+ZN/Ym8hS2KaM4UyX2IUFkWQKOaXMM34ycLCom4
	 1E3nfZXAJ3hVZrIhTc1RsKMEjbiBGTLOHixt+t1rit/8wjq3Jyb3psce0zLDsV9XeoZFv
	 XsgD54qvXEEhX0BGDze+ddP02B/y0MWWZZTVzXrgyJqGMKJU4A3//5DV0do2g9c6KEq4Z
	 Ak6VDd6IP3SbPTO/7w4WEHTSqzN3HQ+HBtXIFRaJYFUKJSWVKzuUrOiYcHqAvgDqWS4Hz
	 2Pq+zUCHwhPNmCF7ToQ7fPv/86sev/8LjuQ1fc76Zc4CgddxSo5o2kl3BvOA5bdztEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V91vAu37b7VgbIrFIQZ8dWMTWNr3ITT6tHiRzMerB9E=;
	b=NTnggWyKUj/nOzSY6TRvVd3o+oq4d+su5ZqUGRTtd6SdpKiW10xHmq6FMzprptgJduOe
	 TTLvkTEH7hucDFXoqDDppx4BA2gGdmfMfGQp+CwD+qJnUYKtN6WcLAkeKVfYevT0EA9hT
	 e136x+Y1SGXvqvGt6Cebm0R2e7bugf9VHA0rorUYphxv+Kj02aEakolSjiZLFL8sy6szd
	 aPOiG1zAOSyYJi6HtaAsHKDrDO7WoYGSlwb/By9K0U+pEyhz+1OaJYD9VbAFD0wAIr0W8
	 UgILTQu//6MMAQkYhEu3NvYh8Frf9PNw63k1N3TcUOxKnTngWnNmDOgvZ/99dIrDFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPvJXADS;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FB9606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 07:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPvJXADS
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f3f8e00920so3879475ad.1
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 23:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803051; x=1797407851; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V91vAu37b7VgbIrFIQZ8dWMTWNr3ITT6tHiRzMerB9E=;
        b=XPvJXADSgbUoEZGXMLePDyCsoQ4fCW6tsJ9mLILwtqoQAQ0a4sARZSoVnrLk6x4Qlu
         LFlczE2yrlHjR1OgfNrpXgaVZ09GoNIzHEx6JtJL/7M3/IDX7tMRcYaVZ4GOJMC5CKar
         uoy2bMFNPkFywpEU/QmBvQLnxHHOzq7rGYyeRU6r0OXqc41n7r0k4gKhdV6/kQho7pWR
         XhfHO7P50grbfEuXdkq1PH4ykZTqGYszaLY/PQkjHcRSwF+qusJ83w/XNuwlc6RO/zGH
         0ShM6q1MgwyTakr2Qmi6ss5CuHosBxSzg6KLgnfGL2M2YBZMA/oB4coPIdfs7q//By7h
         sxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803051; x=1797407851;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V91vAu37b7VgbIrFIQZ8dWMTWNr3ITT6tHiRzMerB9E=;
        b=kFNj2iS0678Z0HBW4j5GSijWHHfUX5aG0KMieF9Tk+vyNWaQV4nuQjCEhyVw1Bdjo8
         VEy75K8vW50gTVhi97Rv1kwt1uCEbwtahzBz6YftqaKo8fCGVLWjUPY0rd2IM1T5IxZq
         PfYIIE+gIJOOxQyw7ed39jaPDzhKecUtkL/NMLiRXJfyn8CUfTbYtRqqhp2Pk7GWPyB6
         LEO7tAwo/kwiXFCIShMAucZdOph9dUiIYLZJqqAWfFIyryeSn6Z6VhzKkl470MnGDA7W
         2wJVBd9r1yHtrix4Cq6ASLe46aHTPjX/SkUKlaXoCVJgvFd+Rnpdx2DIBCP3a4sO4lkw
         0RXw==
X-Forwarded-Encrypted: i=1; AL+hErFQfJkaNj0iEV7QQIndGuw4hpQun4k7vrvNgDNBcM5XrMXQP0rni5uBRtnWigWcLltoEiwi@lists.linux.dev
X-Gm-Message-State: AB4q+uEZAlnW4RHWIOPB1mTxFOZah5Y8bYLOTCrYmKqXTv+8mfn1uANW
	TTi0UZ4YoJx0Sj3FSSFoAiW/uoNbhH6hPB6r28PJTzvYwPTKeXBOWIez
X-Gm-Gg: AZFdTZe1YLvtdUrrVhTVhEbblTRhiE0+qnRkcZsCZ/bHwaxGef6LYgjeIwRIsPqq/hz
	v41tfwLT1D94JBuHIX7QdIkBza/DXc7yb4JysgjyfVEDyNbj8AfpBwrz5V+0dfcXXw46Kh/pwj3
	MeX/lpKwctFpU9E/nPkX4I+nWltSha0mrwvDVfU9aKZYgmIwGHW8WODkuooojkj8e3VH/7EZsaT
	U1GJhNu5soehq7jzJdDrVw338ANtN/sIahLoHqAHqikkS15y75IhbjlusOOEJFaOgKeyFFIt7UC
	7dcG1xIxZfRvF42XNV9I/OFyJ+S7miAblc7QjTcesy9gPCeAZKfhk50/rHUbEuOryny1Ie1rfOW
	pcTeTmiz3vyzd+kQaEFfixkh+Bp8Hlx4VhWmUmcijnd2Q1nuX6SpaMqLm0hnV5xOQf863SguZbB
	X/g5TEc87Vc6BoPLvPr80AWaVepC1/ft07ViVfgCXwrgEUAwtyKlk1OsckSFrnvqwVCbgny55N5
	W340DFO+HqerwDFZDSlU5i+HTPp7RTqvQxhpfpiPS0P98KUDFUZwJzX6v/Z1f6dJYfX+/MxJ48k
	b7QtZWURSSKARPAcjaCawgnRCVg4aXkoKjJ1NkFbPAsf1XW3DZftsQ==
X-Received: by 2002:a17:902:d542:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f3fe7ac92amr38547605ad.13.1796803051458;
        Tue, 08 Dec 2026 23:57:31 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c7ba4sm10704145ad.41.2026.12.08.23.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:57:30 -0800 (PST)
Date: Wed, 9 Dec 2026 16:57:27 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v2 02/16] ntfs: trace cluster allocation and freeing
Message-ID: <axkJ500jOsh6pmfC@hyunchul-PC02>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-3-dand_wu@163.com>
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
In-Reply-To: <20261209023610.1469006-3-dand_wu@163.com>

Hi Dandan,

> +	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld count %lld rollback %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
> +		  __entry->attr_type,
> +		  __print_hex_str(__get_dynamic_array(name),
> +				  __get_dynamic_array_len(name)),
> +		  __entry->vcn, __entry->count, __entry->rollback)
> +);
> +
> +DECLARE_EVENT_CLASS(ntfs_inode_result_class,
> +	TP_PROTO(struct ntfs_inode *ni, s64 ret),

The result is stored as error, ret, or success depending on the event.
Since these names become user-visible once merged, please keep use int
error.

-- 
Thanks,
Hyunchul
