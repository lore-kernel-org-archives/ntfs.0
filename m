Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601198;
	b=u0X8+arFwpuPDNMhbofJFIiEV62na5q2SHTyUBmX/JsWAEhaD2IJlRYOpMqlvY2+ZYMi
	 hJI9HfOfi4UJxqJuCZMGsGAxbuK7XEDfySrzLnKn5pxPKDj3+bKYczu2GuLuWV8N8X3oL
	 oyyFjRVK3JDQ7TikDP1jwUVEAYOuTpUC2hjSwfXN3oey3mvCZeeXreMr3MQKi5DB5cirT
	 LWLMBzTyPd6qg/IEgPsA2IN7II6DjixoYiB0qB4PS+kH0kMSamnyhv99xwJ/8XdCZ2df2
	 WX7W0v3NwsIO4vrn1sdm7ldN7+7qpdsnmK387aF9EIDrUDk81GT/G80VL33FUuwwYVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601198;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JDmQjv9C2brBXK3pcsLGAoGY8D52yv7HXfJGFGf7Rbc=;
	b=N747f3ygcFdP2lX9Yuezc6WOELJbU/ykAsBnVb7Q+l/CgEnZLDs+216bCC4lb0jOQTVz
	 Fze+CzHNffozIxcCffa1pgWIUjgey/cW8078dq08i3YRPQLXXBaRw2IwUJdDmRoVto7LT
	 NVyO1VqH5nxirnsZIrH//Rm7ibAKABUU4sYpkDlaZTHMqXh0UTsVToYGh2m+XKau69f4B
	 3/SKsoBWlyT+1Jh/xwuI+f8R3OlCexP7wEGfcooo5DRXCrxv/Buc1gxLYkGZpRifUPU6F
	 eqPMfFnMaaRwRh8/cUORvEtUeVLVFMAOYqba5Na15AerezvEh1Pj3tW6xVsThGALI4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNFV79eA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EC4606A332
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 13:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNFV79eA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01401F008B0
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 13:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601197;
	bh=JDmQjv9C2brBXK3pcsLGAoGY8D52yv7HXfJGFGf7Rbc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kNFV79eAmHIzQZg+DnT34qRtqbr5ES8lEghUoypzrOqEc/22foRNVMrwadwHsfdJ2
	 53DvaoiEmCnuB8yxXW5W9vSo1BRze2B9MC/4R7jG/Ah1CHsrOr8OK5tRfKlyy68XZ0
	 P0szbLy5QWXQBwlN2U/6owMN9lAIYpJ7MsiycaX09oIJLqGPjksoEnDKRNEMp3it91
	 0MsFINTTfMXjobYxWdV6U/p5Bz1dm0ISDamF9ab3DogubpD1auqnGG+juRXS0PLt5f
	 nZWiDL65CfvnuU1zq+P52cfr1g1eXmK6FfxImy2yD8HmF1Jb/+qhwRQI9OEC2rAQxH
	 UZc3YfnFZ+jCQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567aacc198so331881566b.3
        for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 05:39:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5VC8a/JfPJOoyTD3zI5/6/oUOuaM5ev9YcYvu/XQCJXfmoqwyeC98oT1uNCYZSwDLOBVn@lists.linux.dev
X-Gm-Message-State: AB4q+uHICxX112SSkjw2V76HXeu4Ws8eL7jW4stWDoFc0+nS1xqDwzY6
	aKQx6YZy7h9DXEW3Q49GQfJHINe+01BvTN35BtT+DurU+x+fxg/bHtAzniIENjE7+IA/HQ9SHWO
	lKkr2hgaU/z9ZnhkEkIEQ/hU7QOessJc=
X-Received: by 2002:a17:907:3cc5:b0:c56:29e1:538f with SMTP id
 a640c23a62f3a-c56a3759670mr433905966b.35.1797601196407; Fri, 18 Dec 2026
 05:39:56 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217145211.213495-1-holyting07@gmail.com> <20261218115541.390088-1-holyting07@gmail.com>
In-Reply-To: <20261218115541.390088-1-holyting07@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 22:39:43 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8vgyA-=MBvB-10bRPrMYUQ2zLkAtQ1pDLQ=+iB0gz4Vw@mail.gmail.com>
X-Gm-Features: Aa3M54pBO3m_ugpf35eD7ZsSUargULWHY10KfLmPdCr_CDBkJFKXOc-5DZzJMjg
Message-ID: <CAKYAXd8vgyA-=MBvB-10bRPrMYUQ2zLkAtQ1pDLQ=+iB0gz4Vw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: remove unused ntfs_pidx_to_cluster()
To: Kyungjae Lee <holyting07@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:55=E2=80=AFPM Kyungjae Lee <holyting07@gmail.com>=
 wrote:
>
> ntfs_pidx_to_cluster() has no users left since "ntfs: fix bio sector
> and length for unaligned synchronous attribute writes" stopped using it
> in ntfs_inode_attr_pwrite().  Remove it.
>
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
