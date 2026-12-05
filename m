Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435438;
	b=qUsvfNtPrFP2whgKtIm6vyrH7pFYdqEEnjPUg0u1hsxwci80s5vm03D6TP457Jy2YwQ2
	 DdDCGEHhSW6pAxdny9rOChHNs9ylWlFLZkyObU4vRYWKRZlWdHo7rQM0PRW552kU7msNi
	 2C3if2M21FeYnFVbEOzbyK3uR0C5b1Lrcu3HV3n0wpHDwX1wcyN5dzId03ZREUMAPjglS
	 puzaiydDr8L4DNFHslB2iV+h6xNMn6g0qiVXe+rcNuK/1vYTEKpu5dqf1qvNS5vv3Sb/W
	 vYnVRCKY1H+0jMqXa8VkqsjZSCHT3dJ59aR5Wr5A2h+wMfloreSs6S8DvcAkM/uN0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435438;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=9jRonqfz/79KvIdI/gQzX/UMymde5JmMjBcObKEZXmQ=;
	b=z8lLSQUTC+w1iqgTitYqMfQadN0+NXEo6rFTr8D9lGcMONKeo/fmNjnTtyxIVfDa8J4i
	 CM8qOT3vNfsa1awu7Za733SNvq4wHAEQdu5MMZPll+/G/oTyLLtSwWQOlLjDzNiszkYBU
	 ISfvcgKAbzWWQd+9B8Mr3r1ICotMFXfdEDA49Y7bQ39Gtwp7WEOVA7WXQ0500pg4zChSw
	 kIq++BkQGdvR6kRNEWI/8vH1+Fq+Wv/xW/o06rAN8pdR7ynW57ypYanLgPNUXr8XCgkqZ
	 ZCx5wBkUDGJRP2BpGLMDKIXAHWGWSeo1kBXJrtbXJB9wusLUjoTrDlw8fVoDDBE2hZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=gJq4h27V;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="m6jB/3f9";
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7233606A322
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 01:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7233606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=gJq4h27V;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=m6jB/3f9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435435;
	bh=9jRonqfz/79KvIdI/gQzX/UMymde5JmMjBcObKEZXmQ=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=gJq4h27VvlhbtaHXCSfwc5Abrf2GigsGlUIMZtF/mz+Vccn2jQKnsJg4Jhq5wFr6I
	 lc7Ucu8ZlyDSOgj2nv9jBCMiVr/H1MwW1FuqKpb9GUt5fJ2pnoREzfMIOA74f/8B0T
	 PMMMkRHBfrV41v/B8OntHJ4RJfMGZY8oAUwMEAAH/Aq0zO21mfksdAdy+Yb2/+qlpC
	 aIR9lIhNU+Kd9sTCOj4Dkk3uV2VLzBaNbsLgmQ7tA8rPU7dZ4YW7cRU6Pwf0A92R+t
	 DEj7le6P/bu3biAgGcnW2O+k9XC+CiEEWGWkf3sE0D4yVCUf+zaXWeQO+VIKs0Tb7v
	 9FyDftTpl3rVg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id NL4MivMYR+e+UMqo5G00kA
  for <ntfs@lists.linux.dev>;
  Sat, 05 Dec 2026 01:50:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435435; bh=9jRonqfz/79KvIdI/gQzX/UMymde5JmMjBcObKEZXmQ=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=m6jB/3f9DEhM8upJ/ufghDn/Xtga99+S2sXmKJpKLxdigfbJpoOX0cYNaYcdBuhU6
	 1gtRbwD7bOzHdhImmtno8QAZk3e1/RlOgvNNbMAcbZX5Ck3UPEeM8TcM8ZEg1KIcgr
	 aAYWAojU1nkxzSn0LXqa9rKV2n70VtZGAT6mTUlzZT9ARhHaPx4rBGZI04OvmLL7NP
	 qYoSDPXHpkFlV1DTFMIOsVCr6ZAtb2cPCOI/g3Hgaxoh3r3JqlX3hrX2B8wTrezi3O
	 sSuym1eJEUhnUGFiZd6KobgN1IMnLsPBRrGh3EoPVKqsvu8nm6zq9SZaVplnqlSxQS
	 Y+LDp4TmfuoJg==
X-Session-ID: M5WtbhslRdi0sIzGaRtnrw
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:50:34 +0900
X-Works-Smtp-Source: swnmFAMlFqJZ+HmdKqgq+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id M5WtbhslRdi0sIzGaRtnrw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:50:34 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Baolin Liu <liubaolin12138@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 ntfs@lists.linux.dev
Subject:
 Re: [PATCH] ntfs: reject update sequence arrays ending at the record boundary
In-Reply-To: <9a259a13-38f0-4e5d-a93e-af26120ed541@163.com>
References: <179634588249.811561.2216961267966619066@skku.edu>
 <9a259a13-38f0-4e5d-a93e-af26120ed541@163.com>
Message-ID: <179643157806.1720723.17881170362290712561@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 03:36:15PM +0800, Baolin Liu wrote:
> Could we update the bounds check in pre_write_mst_fixup() as well?
> It also decrements usa_count before the check, but still uses > size.

Yes. I checked that path and its pre-incremented store has the same equality
case. I will update both post_read_mst_fixup() and pre_write_mst_fixup() in
v2 and add coverage for the write-side bound.
