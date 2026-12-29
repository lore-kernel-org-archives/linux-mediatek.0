Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A125606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 23:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uWbOTEC5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmP1jRgf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=; b=uWbOTEC5Wv+tK7yb5RNfLnMyP8
	vxfJnNa6wopN2dR4BXKUCLPtj8YgW6o+qu40XX8+woslAaQwaaCxGIVX379vz+3GRReAr8RjlkVuk
	nYrlSQmHVE5B3vpz1JeljAnPB2oGYescxC532XIMf7kdA6ROyZF8wRGZhfRR9xhhAc902I7g/Vk+Y
	Q3sYab0QRTKfiMR0C3h3voOKKQ26vbjBhbIQvE/DOnaHeoOz4iyqiPFcn3SuFzN9hyPkBBMVqgjKR
	lsgCT3w8a0mBdsND0WhmDngI/3dIrnjN5QzsXJfynAO9UNzwf1XfdCIRAW/chlN6K8Gd82Q25vMYs
	n/XaHbcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xignR-00000004nfT-2kvW;
	Tue, 29 Dec 2026 23:40:01 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xignP-00000004neX-1Bi1
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 23:40:00 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f596345d15so33830145ad.1
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 15:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798587598; cv=none;
        d=google.com; s=arc-20260327;
        b=UUZ8n8sdgz1DOnZGA72Mt6S58/Zkfij9E14ZWO8WP44GJ//OeHyWY3exwW639SzK0U
         X8IeD1zU39c9NXjJC3FDxLxIte0McSkry3YKGPFmLvy/8J5BMlwAvMAzjW9rC6xoN93B
         8VaZbMvJYns/Z066/N5hqJlaOZqaz+JmYxaKqnc0nFr9qcNGLFz9Ubm6obPKLGp4TFd1
         3UM0m30eKaNnJhL0nA3O0zjsQe+GnBTmT6pNgl0Dun1aAislCunQz/Vr3xJmg1mFPzVa
         fQRK/cYP1oxQNJhmB3eYZ0HroXPJRJmAmHlMYTO5fL5bLozdSLTb8ps+TWg9os9R8DLz
         U3KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
        fh=jbkhiMAtjCrBCa9hCUXKdREaEru4udZ2OBWw5ZC5RPI=;
        b=TnDZUgxMp0NG0+8+RhbKGUSgjqzrvVERUNA7sa9yKftZGUAZiIw+je108TQO7uoU5c
         lhc26rpyX5Lv3b7Lz9aroymp6dwoKClnkfo//oHFJui6HKWht+Q+Nl/9vYHEuxK1bHRt
         +Xc4Nh2EPtrxB/F7jZUs26czelxccGGVoOdqPnN65LuUfAtYf1epU0O8QchuYII3lD9R
         AFyOkJ7Xb6XEmlHpnbzn469qKm76ZoGUffa/crcz/JdBuL6i1ArtQ0LAlcFuccrykR99
         LR9wkfxzejoZt9vgC6TbCh5VxHedrTRfMztCA5wNltXqNyG5zk0VH0XKG0T8fB6Gb7FP
         s80A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587598; x=1799192398; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
        b=DmP1jRgf6xVrZMY1rIV1nxK8MD/UpWTzxxWHR+p/aV00MVLF5x2oOXN6fhB3NvYan7
         vmbRYUY/+hQAmA39cH/8lZYdDKXVfwAZnNWza9I00t9eTuGAS2tu1zdMMnSMA4LooUoE
         qjKHFbZtkAcKkDCLiwRutML86yRwm6Uz46VH+uwM9IpTGn6oK7bDcNgKKNW4x/OTqg7r
         52jBzVM9Q8eJWWCDkQt1t9Auuw+L6A+k0lrhB2F5a2AJJvafmvxpaGAD8XvNNMK317NV
         oVNBNB9X6Is9Srh6rQ2eJbZeMgIZkUaXvTpxfiBYT2KRYNYSaKaBTkkEutgdVxvoXNGF
         YJyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587598; x=1799192398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fotnwohOeVCo3+6DIV0WXyQdD0ly7FIWYwFsFaFzGgA=;
        b=ZK2pPhgXav9hrkDqjZX0OmNB8lRHUlHPSIlGim4wsqAMMi66saaq0mwdal//rfFXpX
         vnYag06St5P1I9d4QO0BZuG0k7bTuJ1ojxNWyP611lgtq0kIjyNpnNCcgRSRLNlp3NVQ
         nl6HvCu4J/GDXhinFWqXlMpYe2EMlzCKV42zHk+oFnvDA7GhmRZ4RlpDu9ZsNy5xnQQO
         AeK3OY+C09r/DfOIQcoXswNPoOqGgNCMg6IAPif+hOQYd68qvV0gRd7/RBk+nA0wMND1
         snV2vnEsDypDMbHfd8vDyL0EnUwblDy6AJxJaZpFh4K9k5bHvcuocIacOh9g9Dd8VXO7
         S0QQ==
X-Gm-Message-State: AB4q+uG6BlQdaIu+mz51YHBslRgUxwclyrJk1XmTNsRf45WNcxUyvKp0
	85qZyZ0nieZoO/1b1SsLLnD7YYsdwp0Awn0Rp+Y2JPzUt978clI5fMWLHWtEW91aacRMlMcRaue
	f95VIQINmeWXk0mP3lgIb7UgdLVrR/oE=
X-Gm-Gg: AZFdTZcAZ7+7IXtlRea1Sf+hJNEsJl+/4YdRAQ6GT5ONwzWe7VerrYeu7GU9vSUw8nL
	tiCIMZDwR/xWfGhgbPdoAP4NqJJkmgiy4vrkk7vBB94vkAFJWwvBa6kJygEpSZfuW6Osi5utpKG
	amjT+kByoHPsXwpsg22v4yRlKxMo+T9yYZzh2IMcxyMLM/stS6Ztro7sY/bBJGjs9wdXZRa+C7s
	a5Mn4r+Vy19dEcO3aVujMKFGRWBZqhcVzOEGdHEgFBqJJL4npTfswZqnMkFWlayWSYq27Twb7Xf
	uTPph1Ge/zMI0xi5UADLe4jB0GWmGdDxewb6KmrxWs6a6dd6rCtXhd+tKPaNRnaXXPFFhBmq+qi
	qaYkiOuovzRJTBvGXYIFOHq7J41ArH4uaAH/iD/ujDjiV1XPj/g/LlfzmPPswk4E9RoZUcsBwfi
	R/E9rp4tsQvLkwiuKUuKdxAKABV485sFMOmzv3LGp45ou6M41vbFI8znKgulozVWQk7rTpOXcCd
	pMkHPmaIA9jTSk=
X-Received: by 2002:a17:902:ea06:b0:2f7:192a:2265 with SMTP id
 d9443c01a7336-2f77232b582mr220165425ad.45.1798587597878; Tue, 29 Dec 2026
 15:39:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Date: Wed, 30 Dec 2026 00:39:46 +0100
X-Gm-Features: Aa3M54ovyX-WiiWeU2uqtkrLgxkUalgctSMWePds-6ihFKYIOlHxZG_R1K8QsUo
Message-ID: <CAC8rN+BQkHogPiaqQcGFa5ZAj8_bCoqEos4ePXFbKgzhkyekrQ@mail.gmail.com>
Subject: mtk_ppe: MAP-T on MT7986 binds but returns frames to the CPU
To: lorenzo@kernel.org, nbd@nbd.name, sean.wang@mediatek.com
Cc: linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	netdev@vger.kernel.org, simonebortolin@hack-gpon.org, 
	Federico Cappon <dududede371@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_153959_329592_1E40CAB8 
X-CRM114-Status: GOOD (  15.39  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix, Lorenzo, Sean,

I'm experimenting with MAP-T offload on an MT7986A (NETSYS v2, Zyxel
EX5601-T0, OpenWrt main, Linux 6.18). Translation currently runs in
software: the MAP-T rule is applied by the out-of-tree nat46 module
(OpenWrt map.sh) together with netfilter. Mainline already offloads PPPoE
through the flowtable: the PPPoE device reports its session via
DEV_PATH_PPPOE and mtk_ppe adds the encapsulation to the entry. I'd like
to see whether the same approach could work for a translating device, so
I'm writing PPE entries by hand with a debugfs injector built on the
existing mtk_foe_entry_* helpers. The goal is to find out what the
hardware can do before proposing anything upstream.

The MT7986A datasheet (BPI-R3 version, v1.15, 2022-05-29, section 1.3)
lists the PPE features as "IPv4 NAP/NAPT, IPv6 Routing and Tunnel IP
(DS-Lite, 6RD, MAPE/T)", followed by the note "PPE features mentioned
above require software porting to function." The main features table in
section 1.4 doesn't list MAP at all. So I'm not sure whether MAP-T is
supported in hardware on this revision and only needs driver work, or
whether it's not fully implemented. That's the question I'd like to
clear up before going further.

So far, MAP-E (type 9) works, including NAPT of the inner tuple. With
PPE_FLOW_CFG bit 11 set, DS-Lite (type 3) and 6RD (type 7) entries
translate instead of encapsulating, 4->6 and 6->4 respectively, with
valid checksums. However, both write the TTL/hop limit as a constant
taken from the entry instead of decrementing it per packet.
With type 3 I also saw the traffic class cleared, an IPv4 UDP checksum
of zero passed on as an IPv6 checksum of zero, and a 1501-byte IPv6
packet sent out on a 1500-byte link.

MAP-T (type 8) is the problem. With the same entry as the working type 9
one, changing only the type, the entry binds and the key matches. The
info words are:

  type 9 (works): ib1=3D64d0004f  ib2=3D00f08501
  type 8:              ib1=3D64500146 ib2=3D00f08501

But the MIB stays at zero, and every matching packet comes back to the
CPU with RX reason 0x16 (MTK_PPE_CPU_REASON_HIT_BIND_FORCE_CPU), as the
original LAN frame. The MTK tag has already been removed when the frame
reaches the driver, and there's no DSA metadata in the descriptor, so
tag_mtk reads 0x0800 as the tag and drops the frame. I tried bits 21 and
22 separately and together, with and without bit 11, GLO_CFG.SP_CMP_EN,
and different ib1.sp and destination port values. The result was the
same in every case, except that bit 21 alone causes the entry to be
ignored.

Questions:

1. Is the type 8 layout on NETSYS v2 different from type 9 beyond the
   type field, for example in ib2, the L2 block, or extra words for the
   IPv6 addresses?
2. Does a bound type 8 flow need any configuration outside the entry,
   such as a global register or a BMR/DMR table, that would stop it from
   being forced to the CPU?
3. On NETSYS v2, is per-packet hop limit decrement and traffic class copy
   possible for the DS-Lite, 6RD or MAP types, or is that only supported
   on NETSYS v3?
4. If the hardware supports MAP-T, would a new DEV_PATH_* type for a
   translating device be an acceptable way to hand the translation to
   mtk_ppe, or is there a different model you'd prefer?

I can share the injector patch and the captures if that helps.

Thanks,
Nicol=C3=B2

