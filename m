Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822077;
	b=cAtlEpDqz+qvfUX187fBCbzFJMV5IpexN8PWZPapiUzgPD2JN1ypVvEuK2EEoT9VP3lw
	 Fsc67xrrZSQk3Ubm4sfgTq8ToGhh011F1gfyobKwS+Sw/2GbyG0eqdZFRn4t6UeEYCywi
	 LRjTT2bLE8fgyBRqF0SNZKmyOcIrMpT00NlXlBUdy/F0FfIgytER2VqVh5bZPRbFOd3a3
	 TN/qVFn+AZtvDASNzT+5KMt36FDdGzpsnhd+VBUb6wu4oYHaxz96LM1GmuuxwDgu/BVV8
	 Rc4fUI/6t39yN7phzXG5Gthi1LHi5cdlVK1eljxAhPvtd+BKYy/t3nRTNqd0aG5FkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822077;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i6e2SRizaAf2fjLzZhLt1vyLS5tNqtosr5bFvpuRCD4=;
	b=ayx1UYc2Hq62gLPNUZpm42pqrgwUqp7N4O1nKEtlewkx3pRlAzXzXH4oq8unvYEyXkKI
	 mkSbMukbanz5qk/BhCv+lsjEIELW7WUDojBtZivZVOoC7V3SEaEovzqqZigm7dCpF8U+d
	 mvjafH4Iw/fcMgbwh42372gbPBrHcBVKMPFEd42wg+CDvFEMfCODn66Z5dFwB/qXCKn93
	 +4LTUuKakv+QUND8wEpmaAF57g74LQy9CIfsfK1p/S7w5Oc8ANR1goqXl2Rz1dJwiMnHn
	 fuuLoYI3v4leh9cWaA+3ck2WCkj3hVjQDtZXPpIEZ47VqZ8pwJiRtUtEKkLcaW/uhbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ5UbJbm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11858606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 13:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ5UbJbm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99E41F00936
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 13:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822076;
	bh=i6e2SRizaAf2fjLzZhLt1vyLS5tNqtosr5bFvpuRCD4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WZ5UbJbmQU1wi/z8o/tAyLoPzMzu3ZuITZ+WO835+ej/CLO8skBmTFznzxiZwJsBM
	 vyYHE2eveSNP2bE9xuvXmeOcbvS3EC/Cou9IXLA/ovmcEVWu3DeMcUsmybJMtSUsk9
	 Pb43Ei7+Y1y+2YGNX+fH0SwZm0MDRZ6jV7a3E5dViA+pSUhIHXjbRrU4dV+AuO7GrF
	 oMbRVSdIgPRGKU7vtVhL9GCD0NLWuIH1Vhycp1WsPcY1gIjgThVIiSkkUl4qsnUXNo
	 Eq3mY5+rLKKwNnNaol6p1/vmKBrSUnlg4T/SKEcXEw+88kCidfcr6FKzLjC7Vd1i65
	 0s5U1J/nMbnnA==
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d07494b0so20950507b3.0
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 05:14:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8V7/3jKesh96VXP9J0zLuGvncUGdbbkKJgy+wc3mJVmsqqqblHAkFF9zKEqSfzSBIn8ls@lists.linux.dev
X-Gm-Message-State: APuU4Z+74yObhpAAuDS0FzGXLAMlHgbtv7L6756nRLomiUY20dNbbvfW
	WZmPiyKbZL4qjcVCPLt2k9AaGWZqfGl84eeOiNC9JVl1EnmsafvMwndSUMFOQ56f98L2sCGy1+2
	Ho2udlK/TOXnGInmhUdZBH6oGvk875cA=
X-Received: by 2002:a05:690e:4810:b0:67d:a846:6e0a with SMTP id
 956f58d0204a3-6802db3667cmr694814d50.51.1796822076072; Wed, 09 Dec 2026
 05:14:36 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179653694340.214440.17561939068271018302@skku.edu>
In-Reply-To: <179653694340.214440.17561939068271018302@skku.edu>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 22:14:21 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9zYkzKmS0AOn_G+3rm_zzvj5xRj-EF6MESi-DdZBVVTA@mail.gmail.com>
X-Gm-Features: Aa3M54pv-DACjm1yhcjwS76SGocWKvx25Y-9JHadTeVnKEdV9lOlwj0LhvdgHF0
Message-ID: <CAKYAXd9zYkzKmS0AOn_G+3rm_zzvj5xRj-EF6MESi-DdZBVVTA@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: reject update sequence arrays ending at the
 record boundary
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:03=E2=80=AFPM Kyuwon Cho <kyuwon.cho@skku.edu> wro=
te:
>
> post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, then
> accept an update sequence array whose last element ends exactly at the
> record boundary. Their loops advance the USA pointer before each access, =
so
> the final read or write starts at the first byte beyond the record.
>
> Reject the equality case in both paths so every update sequence entry
> starts within the record.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Applied it to #ntfs-next.
Thanks.
