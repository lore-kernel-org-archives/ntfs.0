Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850702;
	b=jjctOGH27r08MD5hviaCdmJ9kzL/B3G35OBdSvc57rP9lrF0zswAEQ8KBPZc2mNjllos
	 25S4ryrlCtDlcZGcdFg6Ue5+S48HrGFsrE7eGXbelAiMHWxAcA+H+reVDMYIENxgXKiCz
	 fro2NYyBP21qZ8nW1R+VTgA37cIMHji+/Z0HI/+ROS21c8kMvNYyRu09nTSR4ARF3TY45
	 ivwlwHcmPOxbwXJ+IRdwT5FSyvZzTGTTpuhXIdY4WQp6Cungv7IOT7LZ+bKdoMTGfAY05
	 rF0iV6aHFGsV8EjP/QoZw8IxSdX/JfRDeI0RI3lfkZGSfU2Bx1wuqCLkoCav/PXYq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850702;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mr6dXzbNS/GBV50gtTnbesN6vp8w5nLxiH1sEYqQkL8=;
	b=N9PMlX0Ljghn158hWYQrwLFwkqXIIPZNv+smY/KhYcUKgoLK0D6t6EMpOKY5D8ck8qMU
	 wTWSNkFUHyNvM9LzvrIv3nSbT0qmpR604If7mwCldyQOnl5a6sgfOCoGbIO2THWw6BqOP
	 1JwHYX6VhnFkKlFPPdUmQVnE//r/O2x4iMFJhjerIuILo2RCvWyHqRw/Ftm4ZXou7al4e
	 TrHDkGrzISovu4iz+f2T9Hv2KTEkSGeax7wKiguIy8HTrqPfNaV5WHtjDE+5ppm+JUJ3p
	 bEo7dfmuFy2nRaR3ZET3H+K6AiHmaM0YF6dVr0RWBDpeISR1n6hCQMq2X/r0Wj2GayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFioPO02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EEA606A334
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFioPO02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CEA91F000DE
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850702;
	bh=mr6dXzbNS/GBV50gtTnbesN6vp8w5nLxiH1sEYqQkL8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NFioPO02/lPShfF7EAvhkf/wERdW7m/h1x88He8aRhhgXvO3vsBwHIDjTZ1F7Akjj
	 qA9rgs1hxChZl0ZQoEALpGX+8LLz6KXwdx7fDvX+R8zQmqaoPenk3As9xYG48HieG6
	 15vu5kL0ZAe/Z5+2+ra6A7UkcikvbhZ173YSfFApQ4O5Y6kUi3HSkysYJFZbFTBkYy
	 h/0JPETHnnI3HKS3QpvUgXaUVQGX+ay57CUeumsmg0rExD+fvq70M0TArxLn/U4rNa
	 +cIe20TcYSX0L2drYcfzdjijBxX/o7tkdCOlAeg60yOV06fKx56o/TVD7xOi6NNvkk
	 yvr5Uj9wdzNSQ==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so4921a12.1
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 02:58:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnRD2N7r6Rhn+EM6aGvFxbS1SsB23CbSZPPTKRZIMuLOx+D5ngUD0XYf9XZJ4QN1x/MP6X@lists.linux.dev
X-Gm-Message-State: AB4q+uEweCeeHlvNQwM5m1YrrbJOSXSudOvz10nNRK7nWxsE7f9x93WQ
	dueYC+QV6ilV0ZZCcPa5E3Oy1GYgHlOeX1uSOp9h5rGBpMzLWC6QibAGZkBfMXyKT2LoWp0jgWy
	rYUz5PIlvF0vg+QGmNiguKQZ7KgCG16k=
X-Received: by 2002:a05:6402:52d7:b0:6b7:834c:ebaf with SMTP id
 4fb4d7f45d1cf-6cdb6c374ecmr3228313a12.12.1797850700948; Mon, 21 Dec 2026
 02:58:20 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221012820.74133-1-evanfengff@gmail.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 21 Dec 2026 19:58:09 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-CkjN0N5mz23d+9jaOuLE6DYcoN29XgCr-H+hoHE9FDg@mail.gmail.com>
X-Gm-Features: Aa3M54oSCjLOXgmVDr526gUbPvAKshtBlvK0Ni7s2cVwoWXQhKMoMXH6Jm_VZKk
Message-ID: <CAKYAXd-CkjN0N5mz23d+9jaOuLE6DYcoN29XgCr-H+hoHE9FDg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
>                 return -ENOMEM;
>         }
>
> +       err = ntfs_check_bad_windows_name(vol, uname, uname_len);
> +       if (err) {
> +               kmem_cache_free(ntfs_name_cache, uname);
> +               return err;
Please use goto out here to avoid duplicating the cleanup code.
Thanks for the patch.
> +       }
> +
>         ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
>
>         ihold(vi);
>
> base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
> --
> 2.39.3 (Apple Git-146)
>
