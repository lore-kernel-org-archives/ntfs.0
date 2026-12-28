Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432625;
	b=hQRNvkJ4gbZXXp6mErs/+1eIP2oPZc8bbeglH4bgo8B/z1b8WxES43lfjRbSeYwjRaCP
	 tx0JXzYyaVBLM18uKIn8Nbp9kbstik1WhNsG+KE7p4WLl8LqftGWVTcNSPCjW7pQcMqB7
	 opkBoZmSYcj6gb9fhZDDO6vYWYJvetEhJ3hMuJyBldgmp/6JOQpNUXSje2QTCKy4GKXn2
	 0ItetLyC3VriyYl/DTbAx4hE/awrwP+2Qvq7M9PtgCX0TDgZIlgdzyRlK20SKzi9EeC4e
	 hWr233LI/HmRC2RvgQkBHLKELwWFrJYG+jLwFbnVGUMhWkm/qsWJU/LijeoKPsprxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oRYEWJh0ccSwdO61lmm6IppWDq5KOytyR8NDK2c/9rs=;
	b=pS4JBI7S9xAQzgnMPz+YD9m4Y5gXk4OOroxXWjurgqnrCTnyrT0204hLc35uHAB1NsYG
	 McNn2IemVi9PWhg0aT5z3mzYs0ytnGOESfHvFaNdz2b07yD9PFLg2vm1VfSTEGbZH4VOr
	 RTRdCOruO1tDVEOQX7FtePZErw6Jbpuc74OIfuTKZFo0ZKurqTLrxjJ7lGNHmCCqcchy+
	 nUVM/cLYHtXd3VaqfuXWkgDH6YXSZQwSkTEh3wqS3/E6C/81dhQPFL3WJqsOW51GG3tWb
	 2L1ycHTnM9btdtx1zcnAmyOTtjZIIYtmL8ojbvcfWJ0U7owo6d/Y5IpgNTgxn85Fcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9RzgneZ;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DC2606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 04:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9RzgneZ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2242319b3a.2
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 20:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798432625; x=1799037425; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRYEWJh0ccSwdO61lmm6IppWDq5KOytyR8NDK2c/9rs=;
        b=l9RzgneZOKXRZgi7sCqUFJDKzkHOnxM7KYVzUv3mr9zkbhj/3qGzb69IHcaq7p9DI5
         xS7CyOuEvW9qFc1Xvud139pnF6apQK53lb8yupVydT7o0QnW0sytLIFqXPn5nrITZ2yM
         w11OSbJ1JUgyTjwzqSsshE1j9BQmx9hY/rsyBcEIkrAt8HszZTZAmbLiDMcwC6Fzafyk
         hd4FMbA9SEyUWDjh+XLTYwCmL/SZhZfPOU/48zP+SZslbkpw+D+MfN3z7v1cqWczojWc
         Cu8ueD/jAnksBzxVxvJOD0SZ+JNgW7E0Gm8s+jlJ+Z+7eu7i5Tn0BXB5fFDXKi3mUShN
         3pdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798432625; x=1799037425;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRYEWJh0ccSwdO61lmm6IppWDq5KOytyR8NDK2c/9rs=;
        b=jB/6I89qzB4ifgeSgYBojEDUnbMZ1Xy9HbV+ZhaEa+3dxgmQjM1Ry73uXqbWDv+lZS
         vy2CbdkynHRG635A869P/3shVk0M+rHx3y+by+g7kFSqk3MgQH9Z0bbiu2RhVD6GNAVV
         Ny9CXIQQp6hXyt66bzvVaZiCV9RvZ/fDJ8y22fTiQoo4FXyGPn6USi6kQmyPGQZ7JQwZ
         byfa1aAD9PdX+3st9srwdfLqxhUfZK79j81xTGxpEHV6UN6CV/WK7dWlYTyictCtNyIx
         UwgYBj8XqoTrSyZq8pfNiVI09Ccq31U0CMlMX+boY2a/LZ4jyE1tMm4KAV8vo4K6VSov
         WDoA==
X-Forwarded-Encrypted: i=1; AL+hErEHIoutpb4RO6TFp0a3pmbhwZIo5JN81cnm2iWeykYGqI5G3bze5qoLpOStwzcMiHuAM/TN@lists.linux.dev
X-Gm-Message-State: AB4q+uHq2m0w7A0L8HA+ru3j1LiKVfMZAJKMm4pxmHd7N5RAcWEkmWkE
	obJIPKFX+by05C8Bh1rfHAO7F5c59h2ES1k8cROMR44nyn6f+sd4ZdzX
X-Gm-Gg: AZFdTZftCk/hX0PohGzYsw7SOURLliRmvE8v9g/HADzuv7eMRsEZXNCrp/8DG4W0VDb
	WhrK95pCONl630+sWOSvkaxXXoR4ud5qix99npmkiLH7CCJAubs/lAUUCbNtwKikxWIHaBwMnp9
	KlbeGTxF+mTYrqFgaYiM+jOFBxwIbNggzp3kYru4xj52+GgXJQC2+b2HGiI2yIX9U8eY9Ldx78k
	/Oyq17vKDXkuH41ZYnoJV0R83f4pemXH+xD3sQdWDCn9wVa8U5gO+uJvpRrTRRtk5F/XWpUKoW3
	tQy/tQVq7sJoAx0ng/23iCusqnkPwHuyMuVDax/n9l2l54j/7moVziVahlaswI0Anrns02ZuA1n
	kWnUN0geIw9EQvsIeLt79TXmGcOlCuR6YEgNo2L3WdkLCgODQbOCe4GLZ9U9bNFIZbOlGHh3s0W
	gg8+rwCX1gti92b/UqtsLQBJrncwP457JOdHmdilMncdrJcl54GBlhiV0fqwGBDcKcdVaKgQ19s
	0F+UGcGkJlESa9syXbjHM7c4ahqJdzBFVZKBtwxIIESRHFYtFuqPmRBF/5BealNlJdpqpzn0BzI
	Q6PtvyA0TZvnU4XmLcIY1+THvJC/4Vm1Fdo3aTQ3gNlrS1hONTuCjHvxPnFuwKZ31hi+iAPvdbN
	YQgeYL9S+/MpXUcPLuOdjRLCXKA==
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b58 with SMTP id d9443c01a7336-2f7e9b262e5mr56420195ad.14.1798432624471;
        Sun, 27 Dec 2026 20:37:04 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm54649305ad.6.2026.12.27.20.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:37:03 -0800 (PST)
Date: Mon, 28 Dec 2026 13:37:01 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v5 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Message-ID: <azHnbYU9amgy_lD2@hyunchul-PC01>
References: <20261224070122.1439722-1-dand_wu@163.com>
 <20261224070122.1439722-13-dand_wu@163.com>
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
In-Reply-To: <20261224070122.1439722-13-dand_wu@163.com>

On Thu, Dec 24, 2026 at 03:01:18PM +0800, Dandan Wu wrote:

Hi Dandan,

Could you check Sashiko's review comment for this patch?

Other than that, this series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
