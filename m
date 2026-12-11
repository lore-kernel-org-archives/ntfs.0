Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955755;
	b=lJG25nbXTNeO4vXn2wJCIfBBYOeEsYV6oGOky++oZldK4SU0DdUk/03hw+OWg6LzM39w
	 lCOFsdWMBsNB1uwLsLSTbOQijaAyTJi/aL9tfSdcPkUpaIbVxEbmV6Xt9r5mP9yUF5Wi+
	 PyLntZhmupPRbejl4UIVfk7Y138PTn1j8Gqo+pqgnFzt3niltZJVzLuJtgNW7ZBR66J5D
	 VxsAAR489S+18Dvv2vZE3uX///qLtCQmO82axpZHqoPUc8nHjakIRxpTThSRlg/LCj6Uv
	 AqMeAeUw2NS2DBUA0Fb1daVvnydEkGgTaCFV3+YLARLcZaUNps5slSHzpi1+llqhkeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BDmM0XxCTUnzAOmkfIQK0ngOJ8NM3P9v1mUmgV9XdJ8=;
	b=cUf8lri/QCUPyb1U161CEJUNKZhEsFs+KIPcOWHk9y/ivb3pBLmnMxF47OxhXbE+evxk
	 u2C+EqAu+RoY4JV0IGF4PE2hT5O6VUBgLXZHRxx3szMnwmnw9en7AoMauvngz5yBI7yjt
	 uLCIyuW9vh0BmhMtKSXhSAUzHo4VTgO/GXp71zXaCnZcGRj4Zi8G8ShfpcGoUjuB2D5wd
	 uTohtqhkWrTekEsjDu+h1y7pI9ZB5CuMRGy6DSs5/95GwLacwVOCoyVHFrty8gL5fVtSm
	 s3j50QyowIz2m7ykSRomYwjXKJEt0Ug1NzNB6zkAycQLu2iXf+GQ0CZOT+GfYwNkygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfaO7w7Y;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D85606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 02:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfaO7w7Y
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso282461a12.0
        for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 18:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955754; x=1797560554; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDmM0XxCTUnzAOmkfIQK0ngOJ8NM3P9v1mUmgV9XdJ8=;
        b=vfaO7w7YAQrIwyIGLNCAZ2q44j/M3upJwLjUMkRZIT6MFGjHN7BELvNoA/n75ax9Da
         cmUlpkAUkK9K2iJazNsyA7qSKN2oUAg9k4+AgZ1lUrkcTrJxasS2WOU5HQKXQOFdJgQe
         AgZWM4urmOoj8BzLc6sx8FOLsCsdbKXHrUFImWJG85E40G5vUU7QoXDrY3CFxcLn5p7s
         SAjKGV7qfspueNlgUqTW4Hjk6RVGBmKfH0z4Z68GNbxLD0DAdcj0XEzf/GkSKGgGZY0r
         YrF7lUg0xmH8b5KOo9+YjzmaeJ5X47hbNMn1QFqgJN8kQBBFE7b3vXL9T1iROZw/wFF8
         YkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955754; x=1797560554;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDmM0XxCTUnzAOmkfIQK0ngOJ8NM3P9v1mUmgV9XdJ8=;
        b=uukBMe23+q8KzUDoNLf/omeUEfXUImFZbEe+p6x0STxyVWi6YjwUOq+qexCQ51Ubaj
         QYXdB0qfRmnMZTI3xoHIC1BVslitAjqbmk3rj6b335GTmUVi+G8QJbeJsrunV1btdmwz
         wOMd0dwQW3jdoIbUQq71XKYEfT9S2HLC/ANbxhXA5ytPl3tR3mCLc5r+WVKTe67pTYm1
         m2b+pJJ+zq+cIhV1HjUxqnsusW5/9/xZTKF1QTqi2NXNgNoRSyIYhr740KeNNOSkQkAB
         37Q7DZjnei7iERIV9tzxWbKckf+SZd5isXcDEH40a29riH6roLYiV5fcwygGHVf9h2iH
         Of0A==
X-Forwarded-Encrypted: i=1; AL+hErEDTm6Hmlr1TsldGLbjg/lUPq8GjFparAOJ4Z3L/ydyYitYq10V13f3ii+NDXUjeVcT1PD/@lists.linux.dev
X-Gm-Message-State: APuU4Z/PGbq6+Mt67ZQP9YGF57HF/tkYIdDx03bliICpQ4pBu11ePkvc
	FR3e4DvmNpQtiH7taEuQIJiUDpvVHJJzQfutwpRDqKnofIQ8ziQzOXql
X-Gm-Gg: AZFdTZeIOqnCwT9+wf/KCdpuF775NBb4gUOikAzxMRBa9N8JfDDyQgjbb4+XH4B0Wgd
	qHtAfhusxI93d3SuOzcwwLHu30RsXmwQ9yAu2n23YOSsM+jA+TcgwQ4Idrc5Q30P8kLwoFcwRUK
	VE6EtY9Se3uEkbmf/3yf+HtrgZeM/xka1dpxw5DBnAl6U6NSaPSXTmSaA5Hbcq9zgf7dH8/cVBR
	3wn61xmRgTQzIlFRaYMAAz9TDEnwneicCEv53YKM1s/3XnsCmq+t76Cso+OlMhTnCS5imdL07WP
	3kcLs1NgRsnFMHdi+sUmlztjWAbQQl8HYwB41lSNV0rpUqAGlSbF7kGMCQ/2P8MWJUnuvhYcvm/
	bpmY/LfmDEoM+/ab9ndvJ2aWHtTGSOtxQV0wQh0fydk0PQj9b/QftKhWrOeLcsJM6CBXqeHqAx+
	djkXnv7MPmwceSbqQORlu5H6SMH1urYcW3KkguW+2tg9Lid8wrsswL5Mer4b5gi67P3nor/1/XB
	OAyq60H5qUbRYl5eb0UrV4u36CEb9WD0BNIqj2pjy98WOrMRCuzg3oav6nYd7J6IoBeFIseASA4
	Nkje8qMUSR3utpH7H3Fl7npfMC7Fj+77avTmQOUNL2Ai930oYOa9ibo=
X-Received: by 2002:a05:6a21:b97:b0:41e:7b04:bbb3 with SMTP id adf61e73a8af0-41f3218cf7amr1054476637.48.1796955754152;
        Thu, 10 Dec 2026 18:22:34 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c772bfsm436789a12.16.2026.12.10.18.22.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:22:33 -0800 (PST)
Date: Fri, 11 Dec 2026 11:22:31 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ntfs: zero the old end-of-file folio before the
 file grows
Message-ID: <axteZ9aPo7utdxHL@hyunchul-PC02>
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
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
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>

This series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
