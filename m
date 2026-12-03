Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334958;
	b=ACKcMrwwukkBFHmRymQWKV4Q2yXNlF6Yfpyan2GgPrTrx6TpDG7l0z1n42mnUwDOsFyi
	 yvyRNNrU29CEa94aCWZDS9VsnXRU2iI7J9cWQL1qv/zBYWReJEbR52RcHpPbr9gUAlLfP
	 eM1z934f9BHNfnhcsTa/V541xbOQAv9pUOcbKHlBWxM2krVQlPZ/2Mtzd+iL8eI0/SBcj
	 q1B7REAEzJanRIlp8pOtnzgpL4btHboxwYWQ8j0mwhi0Q3XvT3w4H7v76YqVgvQGw6kNZ
	 g3Q8Q6l0luEF6TsWd1aLMPl9d5Zz2aUal89AXTBmM9wCl/Kb0Z4w/pGmFYFAMv7ESJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
	b=HQaozcfO9IYzuTI1fhrGPYcYblg0Q6kRzXbFpvrDwWYVcW3nnQiVygOOSXAWhZH6tHYD
	 0pLATMnUKopEMmoxhLLR6HC2vfYNPFTTh7JMB3O2y86HVglrIPeGDjHkBPorf8UNIS0SP
	 +/Ur+9yzMLyI8W8YYfOqP8T8WY//B87pS2/jYm+4Nu581jhMEXzJIMdddGwt+0lAzW6Tl
	 cKA+Ky4s+UbUJbGrzQkutMUhD/90aL6grygZT+djS1icAMoX6JeUqFS0nlz4zI1LVTGV7
	 G0SO55rKosR/5Ygkrjdz1+uYrrlP6KARtHmyVlI3oA03QTxL32RoOhaGRDPzufGJTxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9210F606A32F
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 21:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9210F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b16539e0dso288351eaf.0
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 13:55:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334956; x=1796939756;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
        b=ozp4kEq30dIgXL9VByOJIvpK4mYVe8pRPPISrSlKk1KiMvWwVbsCJO1cGvdxcVtk0I
         KIMn31dyunffneDclLVEfAQi3bQV0OnUiiVRmVR7GCyWeTflqeze1HEcYPU/asChvKeC
         xYkVfA6XtxiFpdv3yuwIsZgp9vQqX5xQ+ysAq9KFaOSu6DeKDcRn5u/Ro11uzJqAYqww
         NTyEjSrg4v6ypkX/s6MvJEI13dnFPp6ki+UXz8vLl/BzQ7mRmdAgnXHCMqpq7TCT9MAU
         +/Kk6GaYnaxbqpDg7Nus4r5pGtys8hUK+lFjZQML+dmKgPOmHpnmKPJkhT5jPC65p5P2
         v8hg==
X-Forwarded-Encrypted: i=1; AL+hErH65GM5Lk2npKQC63NEESIGseeYvf8M6wPnuGMfzZKEzlzlxwuO8PAq9ix6QrYCIN5JQFJq@lists.linux.dev
X-Gm-Message-State: APuU4Z/7x743o+uDTHi5SsNhJ18r+mIRENft0JORKH3oPv7N6ikOi+aJ
	dT+XBg6koSGwC5Y/NvoAD8J4jow8DZlUHPLYGDvXqVzTUwof1zbHwNO3l3vfqs8gwWnM71LY72Z
	ACndivxGO//wEMyG8RcHKU8d30DlwidLDzs5GV48LlcOaEPv4vIThVYG7B00=
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2384:b0:6dc:99b3:2edc with SMTP id
 006d021491bc7-71b3959c820mr33930355eaf.84.1796334956682; Thu, 03 Dec 2026
 13:55:56 -0800 (PST)
Date: Thu, 03 Dec 2026 13:55:56 -0800
In-Reply-To: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b11e56c.d903dc2f.c40c6.0001.GAE@google.com>
Subject: Re: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
From: syzbot ci <syzbot@syzkaller.appspotmail.com>
To: linkinjeon@kernel.org
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, syzbot@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com, zhanxusheng1024@gmail.com, 
	zhanxusheng@xiaomi.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git

Patch testing via #syz test is temporarily disabled.
Sorry for the inconvenience.

> ntfs-next
