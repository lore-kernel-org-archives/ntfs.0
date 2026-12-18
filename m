Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570371;
	b=z5rxq4NHWcUUSa38DkKjnGOdU54s0GY6SRuaeKcHPX/mVM50SfK+jZOdbd5pUQQcEY1l
	 fPvvLfCMALhSpAHYb5Fyc3Xj6CMIB25OJC/AKciQGKuMd+5ZeLqwXDGqvLLZqCcdeKVtD
	 lQRR/8RZ/yVge3yGozEg1uEueVd9xp9vr8De993y7xOIanz7aSpd/xjSc9xHM4U/GC3sO
	 giipu6Zl8qtTwmFbrojKHL6Z9MhNJTUbCI+GpbbWSxaP5nyTKg2EcRvzLSDUSp/JCVjbI
	 g3ziDwW0zlmsFESGvPFBumPIMR3tscYTgSzxkDGxSt1ZuNCHArw7SHBvR8ji6gnQTIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7L3WcRfeqAeTS/QZ8uQWG0033pvI4zK3mgzbpFw+EwE=;
	b=Xe0aaWhIT2KhzUIJXTqPunsOW70c1bxUOh63v088jQxkLU0rohZF+aCJgQ79Sh1T0xrD
	 W08aoudYwwKoX3Gx+KiD3tDVeKlum5FvtJfImQbEU7wkYLbvdDeILjm9sd8+rkaSise1q
	 dIY/LIUQbjSZWk/sl8EakdsVVe4E83YofR7svrqmxfMKCuxwITiBfYm1tXyktDO0iQeM4
	 LTl+gGmBL+2U5dftvz65CoHO2TfsoCLGhMPeOL3Nkm7ayVzQT8sggVfx/1qQTDBJTDohc
	 kgaZsL9UBJCQw2EGSn9mlDjWN8QAytH1NW6yL7fBP+um65IFmcRVnjNL+eViLTOdf1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORi0Miz0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BDC606A31D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 05:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORi0Miz0
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso8101605ad.2
        for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 21:06:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797570370; cv=none;
        d=google.com; s=arc-20260327;
        b=gzFWVwLbGHWsipW/fduHyJTcm7otLLV0LFXBiyoCkb+47D/FUwD/03oAEMp2cdlbcg
         u2vDWheHRgngGy74aX92JJipozfs+tSQ4/sHueLw8PuWgY57E1BlvSt738jEjOSk5aXC
         eghQ6hI6Nxl3p9pwb5xWdGm+a93vKLcDcakRUPuMxY3aGOSCkoHnLW43HzKhq2yua0jp
         eQTSrs3fyrBh2JtRnnj92PMh3LQqPYRgJYyppifTi26Z8VfKM14VN+F1oyVdHemHrLo1
         tOTantLLh/VZPXfy7etnVKuc/fXAzwMGvNYIjF4l1u4JA0YeDzNLCU13sQMjvPbGrwg/
         Vi+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7L3WcRfeqAeTS/QZ8uQWG0033pvI4zK3mgzbpFw+EwE=;
        fh=bD4OQfapuwbnfnB2u2MBrpfrdZgZe2pL8xtXMuxDau4=;
        b=HRptN12mPPywlzK3xVcjOCCArTb7pkvFJw6vovVyAO6ratB0qE8cJ0zdeD8n7Hp0xc
         GgQHZVbab8r/NjSL+AyUkZSW0pXXz4Bf1dMFcNnkHxYr3aSbmz5a5t3zzHHurTban9zB
         3IqrqPoNc1XDImOBI2PbzWjPCnDEizYw0wNmft9A2TbyzlOaMhyU04Hqrm0zCerwtp6J
         ycOJNQxb1FsgyScmNxKedUw4H3VWY2BJvMP+8TlIoA82syIbxNqxSZWcG06/WqWvIMGS
         TSGZvOT/2Q9IxifH8/gib1DiwfFb2BaPsltIBFvlwXHO6BIaKvfOfiteEueS3LtMdQnZ
         KkTQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797570370; x=1798175170; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7L3WcRfeqAeTS/QZ8uQWG0033pvI4zK3mgzbpFw+EwE=;
        b=ORi0Miz0AoOlBiJrTjjY576M/uKZUBWTOS2MgqTDeU2arBb2NEz2IXM+fYW4wWjze0
         mhsABw7jUzTq9VqsOF4CGE9zX1SSZ2fM3ye7Iuge0BP9rKnf/ycFTUvmgRM6ldVYZNY8
         NxBCxW881Qh3m49qC+UHlsCC7PFOYr3LFYyEUkcXz6x4A+x03Ap5nhTzhzV7ASTh9ERe
         +6eqOXTzZBOeBbPIfy2L4z0FmXzrUtw1/FbjCmSTdd1bZLp+w/VM/XIusJsBtaS90t0P
         EUE+33TBCQ0Wcp2kKlouBVXs5piO3SJ2Z/odZ+Yfe5b5MRH6B040tIKrisPrGHQCLcX0
         TJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570370; x=1798175170;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7L3WcRfeqAeTS/QZ8uQWG0033pvI4zK3mgzbpFw+EwE=;
        b=RgCINZQ6g9XWDUpzxwmm879yApQ/nJM/j1CJ+eCQsQgyukd7P+6p1Bv7JasYbCoIWT
         G/ZgJZYEfZOUK9NHVko6ZlsIq0BB1KY4wrJBCe5r6a2HcVb7o8B3sBc2trjh3Vj2u/hb
         xzjNlHYp+LI+7kK2j29fCJqqIir9wWECuHwuOBl/DzG/e7BgHWq8VLI7kJwTE89Sg3MI
         vJ5EdYLHY0TBNfOPzcIeKYqoHvA0TthiHiLFBvaMS5LscFjaqe0+Ow6URF/XnayQFoNo
         nfymoLKz1l7W0Bm1PNmG7x5522VUY1VnE1wJ1TNlDAH3pUd7blwMRNisSkuhFgjyVogY
         OqZA==
X-Forwarded-Encrypted: i=1; AL+hErGB8IVwAvLrxyZKQ8WGkl1engp30RkHBt83MIXjmzqWhnjOkb3xsC0hvtwG4KBaXA4P5PVv@lists.linux.dev
X-Gm-Message-State: AB4q+uF84Ye36x9lW8VUM4L/iNto+OJSuQ2Z0O0ljorDyypVo6Hehu3Z
	tIQusDD1pFmiKLon4f5mphD24GHbMD7yUTPctWHKux9+1YXE3N/76JhRKrbkJx9EmsnoiKfAfQs
	wddcRWPATuYRIT8fZ7KGf4r+m+8gxzL4=
X-Gm-Gg: AZFdTZd4Pd+n1vUSs9x4GZKmjgqPz6C/7SKP2K/vx7EFdiKfAxFgXP0q3sU5fxKvH/B
	DS7IYWBT6ir+0jJyRVCQnvzWjEL+PdRC1KZrRYIj02UjvBMj+1sgTV47NmHXdeAIVW5uBeCtyoa
	dG3y9agPRgzaRyqGp3cGrIfFmjSGyzpwtvnATYGtYfvlxwkjJcDu7P58sfs9n2VgASguPSxUIh+
	ZEplefI1p6SaYoterzps1+6Lqv+1oYZ8lxfdafUfVr+SwWwc+nX8VWZ/meLUqiJnO1qdiFxOOu2
	sYeBHA7v6mPAMMV2Vby5wyBAU0U6z4scKokj+5l510OEQpqQoslNXLZsuItBuf4bD4lf/uVaV1U
	MdLaFwLDpQQN/74mOmUoJThvmiu93tVl+bTD6wnYpE5BFGbjqDAB5lwIokhvkFjwY/Q6YYbm/D8
	1YnX9G2/zmDjzW8RC83dNpvUbEzx4fWAdvBY8obA==
X-Received: by 2002:a17:903:2a8e:b0:2d6:f6ba:263d with SMTP id
 d9443c01a7336-2f548881d13mr33772965ad.7.1797570370139; Thu, 17 Dec 2026
 21:06:10 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213025856.1980788-1-rich.varone271@gmail.com> <ax-Lnuo15od1ZhmW@hyunchul-PC01>
In-Reply-To: <ax-Lnuo15od1ZhmW@hyunchul-PC01>
From: Rich V <rich.varone271@gmail.com>
Date: Fri, 18 Dec 2026 00:05:58 -0500
X-Gm-Features: Aa3M54oDLb-yv2wyZivXnOmi8nDStsL39SwG0lUykCCuuKABUiCHtvB7u6q0tsQ
Message-ID: <CAHmmf9jAu36gLXsyOTBeP9Sk0dDMXTnyy+gEXJ0CbVMNh96q5Q@mail.gmail.com>
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
To: hyc.lee@gmail.com
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000005f28e80662e177bb"

--0000000000005f28e80662e177bb
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 03:24:30PM +0900, Hyunchul Lee wrote:
> Have you run Windows chkdsk? If so, could you share the chkdsk or
> Windows event logs?

Hi Hyunchul,

Yes. On 2026-12-14 I ran a read-only chkdsk on the same C: volume,
then let autochk repair it at the next boot. Both found a volume
bitmap error (autochk also cleaned up two unrelated records), and
neither said anything about link counts or the six records I decoded.

When I read those six records again on 2026-12-15, their link counts
matched their number of $FILE_NAME attributes. Five of them were last
changed during a Windows cumulative update, before autochk ran, so I
cannot tell which one changed them.

The read-only chkdsk output and the autochk log are attached, with
chkdsk's progress lines removed.

Thanks,
Richard

--0000000000005f28e80662e177bb
Content-Type: text/plain; charset="US-ASCII"; name="chkdsk-C-readonly-2026-12-14.txt"
Content-Disposition: attachment; filename="chkdsk-C-readonly-2026-12-14.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxsixvwb0>
X-Attachment-Id: f_mxsixvwb0

c3RhcnQgMjAyNi0xMi0xNFQwMTo1Mzo1Ny40OTU3ODI0LTA1OjAwClRoZSB0eXBlIG9mIHRoZSBm
aWxlIHN5c3RlbSBpcyBOVEZTLgpXQVJOSU5HISAgL0YgcGFyYW1ldGVyIG5vdCBzcGVjaWZpZWQu
ClJ1bm5pbmcgQ0hLRFNLIGluIHJlYWQtb25seSBtb2RlLgpTdGFnZSAxOiBFeGFtaW5pbmcgYmFz
aWMgZmlsZSBzeXN0ZW0gc3RydWN0dXJlIC4uLgogIDU2MDI4MTYgZmlsZSByZWNvcmRzIHByb2Nl
c3NlZC4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIApGaWxlIHZlcmlmaWNhdGlvbiBjb21wbGV0ZWQuCiBQaGFzZSBkdXJhdGlvbiAoRmlsZSBy
ZWNvcmQgdmVyaWZpY2F0aW9uKTogMTcuNjEgc2Vjb25kcy4KICAxMDEzNDYgbGFyZ2UgZmlsZSBy
ZWNvcmRzIHByb2Nlc3NlZC4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIAogUGhh
c2UgZHVyYXRpb24gKE9ycGhhbiBmaWxlIHJlY29yZCByZWNvdmVyeSk6IDIyLjg0IG1pbGxpc2Vj
b25kcy4KICAwIGJhZCBmaWxlIHJlY29yZHMgcHJvY2Vzc2VkLiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAKIFBoYXNlIGR1cmF0aW9uIChCYWQgZmlsZSByZWNvcmQgY2hlY2tp
bmcpOiAwLjA4IG1pbGxpc2Vjb25kcy4KU3RhZ2UgMjogRXhhbWluaW5nIGZpbGUgbmFtZSBsaW5r
YWdlIC4uLgogIDUxMTkgcmVwYXJzZSByZWNvcmRzIHByb2Nlc3NlZC4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIAogIDcxMDE0OTYgaW5kZXggZW50cmllcyBwcm9jZXNzZWQu
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIApJ
bmRleCB2ZXJpZmljYXRpb24gY29tcGxldGVkLgogUGhhc2UgZHVyYXRpb24gKEluZGV4IHZlcmlm
aWNhdGlvbik6IDEuMTAgbWludXRlcy4KICAwIHVuaW5kZXhlZCBmaWxlcyBzY2FubmVkLiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAKIFBoYXNlIGR1cmF0aW9uIChPcnBo
YW4gcmVjb25uZWN0aW9uKTogNTQuNzcgc2Vjb25kcy4KICAwIHVuaW5kZXhlZCBmaWxlcyByZWNv
dmVyZWQgdG8gbG9zdCBhbmQgZm91bmQuICAgICAgICAgICAgICAgICAgICAKIFBoYXNlIGR1cmF0
aW9uIChPcnBoYW4gcmVjb3ZlcnkgdG8gbG9zdCBhbmQgZm91bmQpOiAwLjAzIG1pbGxpc2Vjb25k
cy4KICA1MTE5IHJlcGFyc2UgcmVjb3JkcyBwcm9jZXNzZWQuICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAKIFBoYXNlIGR1cmF0aW9uIChSZXBhcnNlIHBvaW50IGFuZCBPYmpl
Y3QgSUQgdmVyaWZpY2F0aW9uKTogMTMuMDYgbWlsbGlzZWNvbmRzLgpTdGFnZSAzOiBFeGFtaW5p
bmcgc2VjdXJpdHkgZGVzY3JpcHRvcnMgLi4uClNlY3VyaXR5IGRlc2NyaXB0b3IgdmVyaWZpY2F0
aW9uIGNvbXBsZXRlZC4KIFBoYXNlIGR1cmF0aW9uIChTZWN1cml0eSBkZXNjcmlwdG9yIHZlcmlm
aWNhdGlvbik6IDEyOS43MyBtaWxsaXNlY29uZHMuCiAgNzQ5MzQxIGRhdGEgZmlsZXMgcHJvY2Vz
c2VkLiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAKIFBoYXNlIGR1
cmF0aW9uIChEYXRhIGF0dHJpYnV0ZSB2ZXJpZmljYXRpb24pOiAwLjA1IG1pbGxpc2Vjb25kcy4K
Q0hLRFNLIGlzIHZlcmlmeWluZyBVc24gSm91cm5hbC4uLgogIDM5NzE3NDA4IFVTTiBieXRlcyBw
cm9jZXNzZWQuICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAKVXNuIEpvdXJuYWwgdmVyaWZpY2F0aW9uIGNvbXBsZXRlZC4KIFBoYXNlIGR1
cmF0aW9uIChVU04gam91cm5hbCB2ZXJpZmljYXRpb24pOiA0Ny4wMiBtaWxsaXNlY29uZHMuClRo
ZSBWb2x1bWUgQml0bWFwIGlzIGluY29ycmVjdC4KV2luZG93cyBoYXMgY2hlY2tlZCB0aGUgZmls
ZSBzeXN0ZW0gYW5kIGZvdW5kIHByb2JsZW1zLgpQbGVhc2UgcnVuIGNoa2RzayAvc2NhbiB0byBm
aW5kIHRoZSBwcm9ibGVtcyBhbmQgcXVldWUgdGhlbSBmb3IgcmVwYWlyLgoxNzM5ODg4NjM5IEtC
IHRvdGFsIGRpc2sgc3BhY2UuCjEzMjM3MTgxOTIgS0IgaW4gMzg3OTY4OSBmaWxlcy4KICAgMjI1
MDEwOCBLQiBpbiA3NDkzNDIgaW5kZXhlcy4KICAgICAgICAgMCBLQiBpbiBiYWQgc2VjdG9ycy4K
ICAgNTgyMTU5NSBLQiBpbiB1c2UgYnkgdGhlIHN5c3RlbS4KICAgICA2NTUzNiBLQiBvY2N1cGll
ZCBieSB0aGUgbG9nIGZpbGUuCiA0MDgwOTg3NDQgS0IgYXZhaWxhYmxlIG9uIGRpc2suCiAgICAg
IDQwOTYgYnl0ZXMgaW4gZWFjaCBhbGxvY2F0aW9uIHVuaXQuCiA0MzQ5NzIxNTkgdG90YWwgYWxs
b2NhdGlvbiB1bml0cyBvbiBkaXNrLgogMTAyMDI0Njg2IGFsbG9jYXRpb24gdW5pdHMgYXZhaWxh
YmxlIG9uIGRpc2suClRvdGFsIGR1cmF0aW9uOiAyLjMxIG1pbnV0ZXMgKDEzOTEyMiBtcykuCmV4
aXQ9MyBlbmQgMjAyNi0xMi0xNFQwMTo1NjoyMi40MTQzODkzLTA1OjAwCg==
--0000000000005f28e80662e177bb
Content-Type: text/plain; charset="ISO-8859-1"; name="autochk-C-2026-12-14.txt"
Content-Disposition: attachment; filename="autochk-C-2026-12-14.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxsixvwn1>
X-Attachment-Id: f_mxsixvwn1

CgpDaGVja2luZyBmaWxlIHN5c3RlbSBvbiBDOgpUaGUgdHlwZSBvZiB0aGUgZmlsZSBzeXN0ZW0g
aXMgTlRGUy4KClRoZSB2b2x1bWUgaXMgZGlydHkuCgpTdGFnZSAxOiBFeGFtaW5pbmcgYmFzaWMg
ZmlsZSBzeXN0ZW0gc3RydWN0dXJlIC4uLgpDbGVhbmluZyB1cCBpbnN0YW5jZSB0YWdzIGZvciBm
aWxlIDB4MjA3MWQuCiAgNTYwMjgxNiBmaWxlIHJlY29yZHMgcHJvY2Vzc2VkLiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgCgpGaWxlIHZlcmlm
aWNhdGlvbiBjb21wbGV0ZWQuCiBQaGFzZSBkdXJhdGlvbiAoRmlsZSByZWNvcmQgdmVyaWZpY2F0
aW9uKTogMTcuNTEgc2Vjb25kcy4KICAxMDEzNDcgbGFyZ2UgZmlsZSByZWNvcmRzIHByb2Nlc3Nl
ZC4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIAoKIFBoYXNlIGR1cmF0aW9uIChP
cnBoYW4gZmlsZSByZWNvcmQgcmVjb3ZlcnkpOiAyMi4wMiBtaWxsaXNlY29uZHMuCiAgMCBiYWQg
ZmlsZSByZWNvcmRzIHByb2Nlc3NlZC4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgCgogUGhhc2UgZHVyYXRpb24gKEJhZCBmaWxlIHJlY29yZCBjaGVja2luZyk6IDAuMzcgbWls
bGlzZWNvbmRzLgoKU3RhZ2UgMjogRXhhbWluaW5nIGZpbGUgbmFtZSBsaW5rYWdlIC4uLgogIDUx
MjAgcmVwYXJzZSByZWNvcmRzIHByb2Nlc3NlZC4gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIAoKICA3MTAyMTg2IGluZGV4IGVudHJpZXMgcHJvY2Vzc2VkLiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAKCkluZGV4IHZlcmlm
aWNhdGlvbiBjb21wbGV0ZWQuCiBQaGFzZSBkdXJhdGlvbiAoSW5kZXggdmVyaWZpY2F0aW9uKTog
NTguMTkgc2Vjb25kcy4KICAwIHVuaW5kZXhlZCBmaWxlcyBzY2FubmVkLiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAKCiBQaGFzZSBkdXJhdGlvbiAoT3JwaGFuIHJlY29u
bmVjdGlvbik6IDMzLjUxIHNlY29uZHMuCiAgMCB1bmluZGV4ZWQgZmlsZXMgcmVjb3ZlcmVkIHRv
IGxvc3QgYW5kIGZvdW5kLiAgICAgICAgICAgICAgICAgICAgCgogUGhhc2UgZHVyYXRpb24gKE9y
cGhhbiByZWNvdmVyeSB0byBsb3N0IGFuZCBmb3VuZCk6IDk0My40MCBtaWxsaXNlY29uZHMuCiAg
NTEyMCByZXBhcnNlIHJlY29yZHMgcHJvY2Vzc2VkLiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgCgogUGhhc2UgZHVyYXRpb24gKFJlcGFyc2UgcG9pbnQgYW5kIE9iamVjdCBJ
RCB2ZXJpZmljYXRpb24pOiAxNC40MCBtaWxsaXNlY29uZHMuCgpTdGFnZSAzOiBFeGFtaW5pbmcg
c2VjdXJpdHkgZGVzY3JpcHRvcnMgLi4uCkNsZWFuaW5nIHVwIDExMTI5IHVudXNlZCBpbmRleCBl
bnRyaWVzIGZyb20gaW5kZXggJFNJSSBvZiBmaWxlIDB4OS4KQ2xlYW5pbmcgdXAgMTExMjkgdW51
c2VkIGluZGV4IGVudHJpZXMgZnJvbSBpbmRleCAkU0RIIG9mIGZpbGUgMHg5LgpDbGVhbmluZyB1
cCAxMTEyOSB1bnVzZWQgc2VjdXJpdHkgZGVzY3JpcHRvcnMuCkNIS0RTSyBpcyBjb21wYWN0aW5n
IHRoZSBzZWN1cml0eSBkZXNjcmlwdG9yIHN0cmVhbQpTZWN1cml0eSBkZXNjcmlwdG9yIHZlcmlm
aWNhdGlvbiBjb21wbGV0ZWQuCiBQaGFzZSBkdXJhdGlvbiAoU2VjdXJpdHkgZGVzY3JpcHRvciB2
ZXJpZmljYXRpb24pOiAxNDAuNzIgbWlsbGlzZWNvbmRzLgogIDc0OTY4NiBkYXRhIGZpbGVzIHBy
b2Nlc3NlZC4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgCgogUGhh
c2UgZHVyYXRpb24gKERhdGEgYXR0cmlidXRlIHZlcmlmaWNhdGlvbik6IDAuNDQgbWlsbGlzZWNv
bmRzLgpDSEtEU0sgaXMgdmVyaWZ5aW5nIFVzbiBKb3VybmFsLi4uClVzbiBKb3VybmFsIHZlcmlm
aWNhdGlvbiBjb21wbGV0ZWQuCkNvcnJlY3RpbmcgZXJyb3JzIGluIHRoZSBWb2x1bWUgQml0bWFw
LgoKV2luZG93cyBoYXMgbWFkZSBjb3JyZWN0aW9ucyB0byB0aGUgZmlsZSBzeXN0ZW0uCk5vIGZ1
cnRoZXIgYWN0aW9uIGlzIHJlcXVpcmVkLgoKMTczOTg4ODYzOSBLQiB0b3RhbCBkaXNrIHNwYWNl
LgoxMzIxNTQyMTMyIEtCIGluIDM4NzM5NDEgZmlsZXMuCiAgIDIyNDYwMDAgS0IgaW4gNzQ5Njg5
IGluZGV4ZXMuCiAgICAgICAgIDAgS0IgaW4gYmFkIHNlY3RvcnMuCiAgIDU3NzQwMjcgS0IgaW4g
dXNlIGJ5IHRoZSBzeXN0ZW0uCiAgICAgNjU1MzYgS0Igb2NjdXBpZWQgYnkgdGhlIGxvZyBmaWxl
LgogNDEwMzI2NDgwIEtCIGF2YWlsYWJsZSBvbiBkaXNrLgoKICAgICAgNDA5NiBieXRlcyBpbiBl
YWNoIGFsbG9jYXRpb24gdW5pdC4KIDQzNDk3MjE1OSB0b3RhbCBhbGxvY2F0aW9uIHVuaXRzIG9u
IGRpc2suCiAxMDI1ODE2MjAgYWxsb2NhdGlvbiB1bml0cyBhdmFpbGFibGUgb24gZGlzay4KVG90
YWwgZHVyYXRpb246IDEuODMgbWludXRlcyAoMTEwMzgwIG1zKS4KCkludGVybmFsIEluZm86CjAw
IDdlIDU1IDAwIDEzIDhkIDQ2IDAwIGRiIDY1IDdlIDAwIDAwIDAwIDAwIDAwICAuflUuLi5GLi5l
fi4uLi4uCmFjIDA1IDAwIDAwIDU0IDBlIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwICAu
Li4uVC4uLi4uLi4uLi4uCgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
--0000000000005f28e80662e177bb--
