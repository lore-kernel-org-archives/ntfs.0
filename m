Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301378;
	b=N4ALbpcQM7cm4Bl1KRIcEuhlTYnJB4Rzligfx7ocdbLj0opnFVxQfXO4aaE8vZyaentG
	 485PPyCh5DMY+1QpIORXbpUte2GkdJf7PczTWgc1bE83SZoUpVe2/h7JOsoZoNhRbjDj2
	 JyM+XOooGbH/M2QKToUnIXPXvrIX1jgzaWNfZO66MCZDOBZzFRAKQZ2Hixn78rnNvlHpq
	 l/ZfNs44q4Lp8jIc0Dmspp/XHqK7zQeXuf6Xi/o839ASGTuHMlw6RJchZn0tiYFN5BWeD
	 KQJdJAhPVSqUzekQvxI2kLRPGXl8qYZuma+MYOL012iEsXWXKX7O6OFpXt3O5X+0JyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gGgUYO875JoSvwy4+fMolYu+bNJgijJcP/ZosQLR9Ug=;
	b=g9aXqZCaq8OdhaZhyN15QiZlkT5ihAGXKsCz25eTzDhOveBnFtl9MnoUQ4kwAbMZgnLx
	 LCILz2HDi3S/NcGIrfGDSu0pyUBwU6B/D/4lHtohguOlbucYhbFU3KaZeBwI8j7k3D8Jl
	 fr2PdAdAKTaoAYh0VwS531uwpguhWrZadqQteWnCz/c8UiJecb46SqH2XXNcQf33cKTdE
	 RPoQxGgSAr6IC+F6rze+BP0jecZG8JV8JXFdt+32LYakYu4kA/nzxZoYc6Gn22zBBm1aF
	 gCiToJLLE+G0cKd4P/n2wYIjClWtVK8l9KJq49ryQF2mOya+aKgEmahqwmiWeHVfnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWN9IUXU;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B212606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 02:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B212606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWN9IUXU
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so91702a91.2
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 18:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301377; x=1797906177; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gGgUYO875JoSvwy4+fMolYu+bNJgijJcP/ZosQLR9Ug=;
        b=WWN9IUXUUf5YLwbZRLMhTvp83AZ7HDz86xbTnVUl8/VH/hZH9np+D9mb5TWyOMqJnc
         NtYSOBTidQQMP1tli3h280FFTdENP/R52NtmoVlM4wdBwSufCYiyooKLGlRgDo5VS7uF
         wI4lVoN4wMCKwQALxPH++mFT0cr2gGixk/zvo1HyVkrmlWc91RJOguwHflYLGTmPdCRb
         ymlUq/fIvbDqA1tlJvZ2wc8jP4PGh9p9HZ6/eNY80D5ryd2hA2OtqcTNRYYc5Z17TJtN
         Qq23bvvNzmDU69ARMZj1zkcBn3+OEZ4oJxK+a6ALRghgA8TcMSUs759tSgSPxilpObN0
         7vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301377; x=1797906177;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGgUYO875JoSvwy4+fMolYu+bNJgijJcP/ZosQLR9Ug=;
        b=hD2F/d0ghZE2O9nXls6FGzI8blSZeM9/g7X8RNXnMO2uAGWaCmvWhjj4/W0fPLb4gZ
         fPIZpVmZ97LihovZeUXmovVxzty9RBG25ZSFKgd9T0tCvxrYo6eldmTPtqcNptrSgNO0
         WWEmJsBHVHMpX1mA5Jor2+SCPumyM1NaSQcf5DsBlGpVFwroD6q7aUezB7DAi0YlYEck
         wnM+cG66HoojyQ2itJ4HYivh6FHXAE68Gt5ae+Yk+vVC1wLRMOL5GLw48HUGDvbZ2mzC
         z8NtpWtf8hZJedVz/SszLSkZA9lmxVFdyLN4RAu8VYfWD/O5kkD76OVnxb6C/dQkD04M
         JYJg==
X-Forwarded-Encrypted: i=1; AL+hErFafzOADbKeFc5tSN3+j2tXJRlIxqlffUY2EWOSrE/M799xikRrT3WmHq4HqAZ5dBZQ8Tz8@lists.linux.dev
X-Gm-Message-State: AB4q+uFrNHX8viAdlYrl475VGa1DwQye4YUiRRFcw7McmgLviQYJeoKZ
	M+WS8I1V0uhIaKxqy3ob4F0h67vVikcTjK/z3Sc63vFdjkc+h4FbdUNN
X-Gm-Gg: AZFdTZeCIAvm1v+otmfzfKjxuM54/GHkZ+n9UrpHhBrgQlrejzLtedNSFkytWNgWCxo
	ufeFDf7Jn1DRLeiYwNC2IguavlDv38z7LwP5PiiMEQr5yuYN+1+R6pwaniyjPgM7mhH07+54XAF
	+EztkFMTRGN1NL0kf/0jVMw8c/Ycylan1YkiD+u/hDfUDiMLuhq+ihbApYfgJ2Wnms/vqOt9kSF
	LFdp0wYfLPyDE6aW86FJVVjmu9MP7q3Klh0iKIpNj/O9OXYN99IQ1Dv8epxpzfEScE/n7noh1PP
	/0rEW2rO7/jinOOKEBe+x7/gHDrPZbBwTqllTtPBeD++8wziJCebDigYwpetb631olXoHKTY8zw
	NhXpJtLj2o7EWubVkFn6Bos3IfbWASZ4pCO6vlw3RB+FL7LmeWzcYZZ2PSzZxlQVfjDEdoXv4BN
	hLuneODw2Z5UNpuz4rn3f0SzOA0Bqe/LfD2AVNpbvbq2NB+MsjyVVJj4geYkJUvP0crAEGyyz4i
	PUlU69ZTlRUAoVi6r1r5Zbwz+mgq4/cT9MeG6XzGsE6UA9n6VwAZGD2qOrx5OqykIGgr4P9wXWn
	mgOw6kk8oCHs0cGyPw4yvB6egNiefahqNzO/W/GQgbJyVg0RWvKf01yVjw8=
X-Received: by 2002:a17:90b:3d83:b0:3b8:a6a7:c3b8 with SMTP id 98e67ed59e1d1-3b8ea02b98emr5822499a91.61.1797301377475;
        Mon, 14 Dec 2026 18:22:57 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm561754a91.6.2026.12.14.18.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:22:56 -0800 (PST)
Date: Tue, 15 Dec 2026 11:22:53 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v3 09/16] ntfs: trace delayed allocation reservation
 accounting
Message-ID: <ayCkfbciDQcXxyW_@hyunchul-PC01>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-10-dand_wu@163.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214053715.1367049-10-dand_wu@163.com>

Hi Dandan,

> -	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
> +	clusters = ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
> +	trace_ntfs_release_reserved_clusters(ni->vol, ni, clusters);

When i_dealloc_clusters is 0, the tracepoint records clusters=0 event
though no reservation was released.

Could you use DEFINE_EVENT_CONDITIO() with TP_CONDITION(clusters > 0)?

--
Thanks,
Hyunchul Lee
