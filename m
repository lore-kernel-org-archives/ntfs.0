Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108431;
	b=q1484IkBbwn1uhuh4HgXdScGK/f8QsIvG/fBxWi93Aoie7bBq9KYUVy3OioRAa9sm2JU
	 6EhCyWZYOixOgwlwtFNyqJaM/q6CRCzDC7ayVULoPxpkgpg9qs5kuI0QfwwEy/Ue67XCG
	 omyx/yt6/bBFDd2IoCmMH6EQlIZ2Yb3N1JaE6tagBQwqFhU7kjaZF+Jsy3hMlanRY0exX
	 FajhNm0JlaefSinUdPmExjqWXFsBXiHTAb+VmaK3GfEXolQCMjmMzjHgqJl0pYyEelaCJ
	 sjgcAC01+Jr+c2zDPRXXgO5PNREbuRZnWuqbhitHkPN7K3F3WTLKEENeggyDTAdXZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
	b=VoGvvLJFKYGxm4TgBDnkm7Ui9fg8Arin9ILa3nMz02EeMS0uwpWHuFqW7eF3IbjuDQDK
	 mVW/InOqReCXBdCvc7r4PVrv3y4ajZkvBBVvHvECOhNzsw/XAD0HR8w4ycv/zUhQGeGLi
	 e0hFmyPyNFPyvi5HghyJD9IA0ejnuZBAw0tkxNDD0vFcxq6WiRPcPo8aaDz1atw/BKAqu
	 zBrwfi8kD77AFDAGD3AUwmItwxKB4hQuu89UWsrVS1JcdABNNqSB2G6rS1FZQ6t+IcYbw
	 6bMb7JzBsGKefFU3BsfNrvrAZG/FGJNZLnons+EvTEvmCHYIYlQp6JwVhGhGAZ8ekNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGWIQsCU;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B875606A320
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 10:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B875606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGWIQsCU
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2810689c88.1
        for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108430; x=1798713230; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
        b=TGWIQsCUNa5n2hjDOvOYXopIgydG3oxBOpZHeG2HZcqspa4eolKUoypIQmG5uN4jiD
         4ONrRI7IWqhdAMSm+ZuzU/9qb6oAlwdtsrdyvqbhNk1RIFqtrCFVHKabDgZN9/3+DpZt
         cm4bMOz9+TDwiExitFFt5xkD7GPmbzUA3OZJVBh0L7xKEcEZwq36Fpxw71+V3+CNEfZJ
         1lmtPINymRHETd+ypnWAyHJzfHJbxRmZTYaFrB7BFH1UjGBPm+wAsS6u+AcoXWzTOrlT
         b0X/Mgk0msQ++lMFgs/ZguMqw0yZY7Ww/3ZHfBvuF8829OcNMm/ZTM2fvS1nuxvyTXW8
         yY1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108430; x=1798713230;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
        b=Il5ICMm7wvIGqrMzgKFFfcRykEZHPTayZTTIVhU7uhF/MHnotMOu6Jm4Ovqq1gpEwA
         ZwJ2wiV7Towudewf/m5K4d1DUQwXoDJRiuB8Ihihe2vs1xrXCwDafO+FnOqBqh8ZOK1G
         f/q7Fpss/PwKfFEP/gxnJPFHjwedxP1G4R+z9m2N882kGPh5jE3kSCMYFZZWZZWV5UAj
         pMsxszco3jgmPjWaXyXkx+StRrHnb+EMDvh6yM9SnYsvNGz0h+mZwn7SgbS+zTp74+ya
         y1Na65Q3cSBs5edny1ZyFxt8P1UG1wdMPYBeshRWqsvB/WujhliVkhgfmMX/+Ale+WXV
         HWiw==
X-Forwarded-Encrypted: i=1; AL+hErF/ageHBQxL5YMjnD5myu3sr6rnlLVSrGVUvcvu4OL2NhotrGSB2LN3pcwkruGgkwfRs/xI@lists.linux.dev
X-Gm-Message-State: AB4q+uGSzfM1ow/mT6a4Vbn9yePQHSpGM3UcZ7J0TGl7yEg3mHkWaViM
	D006WHcEnF0VgU0MPuQbH6PyfWfMBMHb+vPRJy/Z40wLGW2ekWAwUYg/
X-Gm-Gg: AZFdTZebahZ+Jm0ov8yadnVNqHtI4Df5SC/tGsM40XjcTdBLTuZ5X55gQP4jMHjdVuJ
	JGwCkUD55fo9QPfNV5oEgXZ7BYFU6L2MhFivFyeLqGNoHBAx0uRtzbMTS8BEy5jYwOWnE3QmAGp
	NqG1TbS9Etyt1XjHwzRHmhpUSw9HJurlCKDg796QP7v9x0wC4ERiATjg8HjHOjfr/87gH9GsHul
	hXUBBImprXAfDLncfV3tLn1ILH6/GCaW5a2+nvF7AFuUHzw2mSn3fx6TcIJZ8hd3YDzmrNbBGLV
	OWbGfrxuiDbJ3js/01DcLfPmADjtHNlZHAkCTTOzgb0Qv8boqfigTDXrK2y3yhvlcafYVgDGBqH
	gprhglbJPui7bjZhs2QKFDDdsSgRu8HBiVQmmyCw/7BHM9ModxAYgZgfUy1YXu/F4DqqP6FBYOy
	JPpVg8JuKarg5cRigwR6E2WaWD/ftyT02n7uHUGrsw3OMwcRBOji0EhF4GBFmZoBcaWMgMbyWc6
	Cx9yqTv44a6BUKHnyaeVp1qAexBaMxrDNv57mfyGXPmE00bNMQwV6VajZKtoPgwF7OUhMKt2o5o
	fd70UXDn5X26LbuwsCS6UJly4mge3NUk3zcjEcHr7T2WJbkBMTvNwedNMdVxPItuGG/9fCNOqk7
	sqISJadUmk7GpwqoxMDrDs7f6fRXw1a6OPWnn
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr8925885c88.8.1798108430235;
        Thu, 24 Dec 2026 02:33:50 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm52221932c88.10.2026.12.24.02.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:33:50 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Baolin Liu <liubaolin12138@163.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: validate index END entries and node VCNs
In-Reply-To: <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
References: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
 <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
Date: Thu, 24 Dec 2026 18:33:47 +0800
Message-ID: <179810842743.68832.3239460806290244682@alibaba-inc.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Baolin,

Thanks for the careful review and KASAN testing.

I completely agree: checking INDEX_ENTRY_NODE against the index header's
INDEX_NODE flag for every entry in ntfs_index_entries_inconsistent()
covers both separator entries and INDEX_ENTRY_END entries (as well as
unexpected node entries in leaf blocks), rejecting malformed blocks at
read time before paths such as ntfs_ib_cut_tail(), ntfs_ih_reparent_end(),
or ntfs_index_rm_node() ever see them.

I audited the callers and length/VCN invariants when dropping
ntfs_ie_vcn_check():

- Checking the node flag before ntfs_index_entry_vcn_inconsistent() and
  ntfs_ie_end() guarantees that every entry in an INDEX_NODE/LARGE_INDEX
  block or root has INDEX_ENTRY_NODE, ie->length >=
  sizeof(struct index_entry_header) + sizeof(s64), and a valid
  non-negative VCN that does not overflow when shifted.
- Since ntfs_index_rm() only enters ntfs_index_rm_node() for an entry
  with INDEX_ENTRY_NODE, and every ancestor block on the descent path was
  validated as an internal node when read, ntfs_ie_vcn_check() and its
  three call sites are redundant and can be cleanly removed.
- While checking separator bounds (matching fs/ntfs3's index_hdr_check()),
  I also noticed ntfs_index_entry_inconsistent() compared key and
  view-index data bounds against the full ie->length without reserving the
  trailing sizeof(s64) VCN when INDEX_ENTRY_NODE is set.  Without that, a
  separator entry's key or data could still overlap its trailing VCN, and
  ntfs_ie_dup_novcn() in ntfs_ih_takeout() could shrink the entry by 8
  bytes below its key/data length.  v3 reserves sizeof(s64) there as well.

I have posted [PATCH v3] with these changes.

Thanks,
Ruofan
