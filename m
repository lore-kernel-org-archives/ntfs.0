Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962094;
	b=gG5C9M3ykHvYSp6sytWX3Zyr9CrG9wICRJZHgIYscWvhUOv/XqFHH/fQHBGnhCZA3/Wo
	 D9sR+pmXPYx7AJZRnACWV9WG7cCNfRQ6jONbrKFXVxbsUfGUMqIAtNaTbd8yxy/QBJIQh
	 Z5ZapyKtOa+JiJYE5zaplp3mcvWPOlJIoYCjraVGTxSJyFfkrcPg4G80vk40XtPNoQYTI
	 gNDWPAockaav8MixhYHNZKQw1qMUKdLXqdCUsrIZDawmbIDM1O6iquFzMTJkI6CRgBlTc
	 PTb2jBBX9QU8NyBhRZYf8cUj3oleIo+UF+RKTgURvXjz8CKvNTrZRKoI7bpgX/A+oiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
	b=Z5M0xi0m6okwx0GoiuMtH1u92g/SO+9gLtkNRzxdPrxRjDNcWhhD4eu+Kkgyz/lmU7Yy
	 2in7z9dCWbQvHWikRZvEnmbC6lKtJEKe3Cw6v+3QfuXrUOrrkeZtDxEi8S4E40s4KBlQg
	 NFfqdxFZkdMZJly6IHq2YGX7EDPYxitszS9G0xUmc2Q2ELweeReKZhpImJEwaFI1HyOB2
	 bNEVbKz35U5A6sgpfOBQ4e8rYMskI7bQKvTFcfy7Lnt8xkk1dgxvHCPcX9ZXuGDLboHWd
	 A7DFWhOCu8ZYALp8aAnZc1PAWYgF4W+ufdxJiASaEHzseXo3GhBAoN7/DebuCBd1tzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ehPHYwwS;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60254606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60254606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ehPHYwwS
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2392826eec.0
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 09:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797962092; x=1798566892; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=ehPHYwwSsunxjdUqP5EYgGh3jUBbWC3eQiDrSF0ZBnZtGkYaqrABUpUNdfxfy4aSA3
         wtsGZquYeqQ30Te76EV4EpwR9N5u1+Y/uW1c2l0XVyx9KvPivHHrZX8bQ1s8ofAZSkhw
         QJjQ1R0MGhunAvkVRHxIssnidiDVwg/9CJQV9Am+8602/QP2KcYYERXdsLNFd8rFfKGm
         +spdpsISgqmwisOF9toG7z+jsZv3095MlCB3QsUHM5oCMHSQ/d3lOlr8CnFlYVMU7NUA
         IKWRc/VxVpFTtrqq0DAkp/EAHkCKXUz1lekmCioSkXfN+IEzY6oHhI6SrIYDJxT9yOzZ
         t7Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962092; x=1798566892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=QzXlAJjQule5AlO+Be10zyM5lgLJwrcXsJOQI7CXiK0c8dclL2YpRKKoZqgPILfj+O
         h0egTppEqEt48bCPc9TUo91pft6r1ZDfCsYl6LHZmVQvzstp1EjLsiwU1lxAtuDGZFAY
         RFMsCfEshUQRbgpcQl9GgceWuqHY3eSR4sYKSI3JZZKoSKerkzgmclcKrZITUy1QhqNt
         gU1uzsXAP1ngTKtLu6MesxLUKos2efN3QX7LXa3wLMqMxBXy3raJ2liJJufdNyo6+3QC
         JoSBIcaoRJbfVnSbph0sLGk17k9XNFQhOb8qL8LgISsVaqwKDNLfe6L1Y9hLYcquuMQo
         jHFg==
X-Forwarded-Encrypted: i=1; AL+hErHwGgVWdvcaFvgpY4upfpJVwFi83peo4G4xFq9/3ngz/mIgXNJGCS6VuHEy+XQNpa9+aI1Y@lists.linux.dev
X-Gm-Message-State: AB4q+uGyRwRURCYVevJ/FhZ0ygj1l706QzdXxbZMw+fqGRIQfSpLCQrA
	0WStv2ZjxqtpNgwdq2fCB+P6tRbZVjg88zIK42cx+KCuzAO1VRPoLBdFtyGmzEut80Q=
X-Gm-Gg: AZFdTZesQQZbEJaXlluIYqduQi/oGNDEl65Oo1iXQK2JyJyeF5aiU9UzNr7xxSL4S08
	LeSXRXosiu/C2rI52OkZRdBnjAZyU0Sd0w4GnKVaGFI3D81L+Gkct9uvoUEwLgYCcYDHY4rS2ad
	TTB55hip090fZj14Brjlv282UzA+78BBGv69aJK3/AOK5w9OHXA+HO9JH2d1jUpk19esiLY/pyT
	i0WkhCjrELXUJYfmKWodNDrBlp+lVv+wTVxsl9acPuYgHcUlUTT3bvBRPBX0xzdJPt8JS5cpsV6
	XBoxF7jkj9Y99SrGKrnEdCbrqG2GrgGsvSSEdwVGd7t8GL4nfVsD+5vs7Erlw4rhK3Cae/fFdZy
	rFQgcBaQUWVS9RH0+DMXQ59tSqg0Tkk1uY1rcHq5BRQGh7wPRPh9pRDxR95OJsV0CCF7FYv25sc
	72Kjj48zYrltyzm1fqqeRtC3xHARbYBomm147i4jMwzzE62gOaNzy0wPbHT09I/hqjI6VbgEhI3
	6QJYXyZDd+ymovPytkzQrlV2LZGEC0VYCSqPM6Z2T5+LF+lwYtwvO9p7M1JSnFqK0WSH/kDPxKE
	HnynV1kDWl3QMYzBQhQnqkPD/pDWMlD/j1X34yAQoY9FnxGnEvZkO5UuLpVJgoMwu8zaiF9dPDV
	b6qpj2aZY51CKIDh1VDF02L9/tR9qFV7+dNVB22UUivi/DP6I4BtzgyvenhYhtheVyIOHP3YrbK
	fDTSWRljWM
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr3695924eec.21.1797962092436;
        Tue, 22 Dec 2026 09:54:52 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm28867657eec.4.2026.12.22.09.54.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:54:51 -0800 (PST)
Message-ID: <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
Date: Tue, 22 Dec 2026 10:54:50 -0700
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
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale
 data fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Stop spamming with back-to-back revisions, nobody needs to have
multiple versions of this patchset in the same day. Give review
some time, have at least a few days in between.

-- 
Jens Axboe

