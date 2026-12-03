Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302220;
	b=ORkcgS2NvixE9nvfQueiktR6aMH8PK74IXleUGKYwS/wDYAUeK9eU0sfZB8sA6kBHidw
	 Sb9M8QUWyTdepV2JUkjxvn5v31+yZipPfnpSeui7kuzawTwd2mzFsVnC5VWyX7i6xhyL+
	 OhdsSfMp4SQ8AbgU96fpgZmiQodSCQ9b/65ekBx0G/EZIRIbY7eUIFAm7EY70IUXI7lP+
	 SkhnRIvKM216nlKnZiKxQ2j+A+TvfUcYTBLuroqsQY9HPWejMJ2naNRey1ixMyD4av4/T
	 T3sijyTR1nB0CMVWjLTa3fTSBrMb7t/PDmE6CoQFoFxChu4FduGOv0dgtrCKJ7N8+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302220;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4dA0ojUZGviqnGiO0uWj61JrjqQSwOXH/G08ZN80Tvo=;
	b=j86403i/q74Ns2sqtgldGMO2DwKVkuORbH0qab7gCdokS/43+DX6DhLsYsT9rcdiT48P
	 Rlnpnbh3s6HFzAxQcFnf4rB5d61ySjJuL30wPoQtIwtUquCANveBo/uKFy5WVUUIlToA1
	 X8peSWoCAo6a18gKSWmKxpm2o/teGvtGE4MzmWZ3ouZISveurJ6YM+iTHD7BJts+ivkgK
	 u8KA/T+9Tr/wA6Wer+1i0jg0/jY77KeXTO99+j0cWBsQ9RVMziBsKPqk/Km+1pABgddq/
	 6OT/8+mZgyfOSCQmUGBLUP2VL7taPDK33EvPMjrBcuCDR0uIvZq/dueOhxpQZQrnJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqACfYaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A47F606A32D
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 12:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqACfYaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0F91F00898
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 12:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302220;
	bh=4dA0ojUZGviqnGiO0uWj61JrjqQSwOXH/G08ZN80Tvo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aqACfYaEfR8j/VWfTEif8J/8DrGcb9yPEEBRy+VvtTnqVBgGPzqMsS3cdcdXCIIBx
	 iWkpTmq4OR7Y9K9DJFvG1dQuSXC3Agow4ZCynd8kQ323JQUHHMQ/0+UsFb3p06Bp+V
	 CO1q+iqpbChOZS7sIlZluo9+0GbLpMJEMhAL0IhyXx+hHRMSWSldgiC7ex17jMZFNH
	 UKJ06pjzH1GhK1PrUXz8o0U8gmVPr2qtQh3RBp3PALHnsje7zP+veMRU87HeODHOPH
	 1mE4lswyd3OwgP7fah6H1ZJLBrSy1D52nUqzBlaTIzfu8hn62XJR1IfnLqbToEzdxE
	 rlDtAg4wv7tgg==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4322d310e7so1460040866b.0
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 04:50:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSU4q2XdqG7S+s3pZTgVJgI8axEujsdryjypPWGAUXmk/UZsdxtJW5sPzsVE10GxWH2WcR@lists.linux.dev
X-Gm-Message-State: APuU4Z/o8mKnNVhv6G2rfYdFQ2t2pRov8f0Zk7tnE9LwRDYIkKdEhwFp
	N/R0RaRoe+2CJQvWOth3j1uggOaQWtrczjKf6tQphqLNKTFKfTsLiMkx/NX7nTVMJ2VzHyJ2GTb
	rFlGblTJY9VbUcgyuWEJkPlfNdtNcpRk=
X-Received: by 2002:a17:906:dc8f:b0:c51:f874:bdf2 with SMTP id
 a640c23a62f3a-c51f874cd51mr1310877466b.48.1796302218617; Thu, 03 Dec 2026
 04:50:18 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203053010.1836576-1-hyc.lee@gmail.com>
In-Reply-To: <20261203053010.1836576-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 21:50:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8tn4aLG7E=nmdOCMFbRs6q2gM9tBdgvi_WnSc+C5Y2bg@mail.gmail.com>
X-Gm-Features: Aa3M54qE-5hZoNxPQacXEZiIGlcMGfk2fqJ3-JDfVsE7FFX_3cCdOABkROLGkEQ
Message-ID: <CAKYAXd8tn4aLG7E=nmdOCMFbRs6q2gM9tBdgvi_WnSc+C5Y2bg@mail.gmail.com>
Subject: Re: [PATCH 1/3] ntfs: bound LZNT1 input to the bytes actually filled
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:30=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wro=
te:
>
> The decompressor is handed the full cb_size although only the filled
> data plus the two-byte terminator is valid, so a corrupted sub-block
> length can make it consume stale bytes from the shared compression
> buffer into the page cache. Bound the input to the bytes actually
> filled, including the terminator when present.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it to #ntfs-next.
Thanks!
