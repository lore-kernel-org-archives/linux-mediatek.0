Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77012606A329
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 22:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAUbX0eY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFOdgoiF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=; b=YAUbX0eY2mvLDfv28MFB4+Q4oa
	0Qgc2K9CmEGm9hz71XZRscCDAw30AGLaBcas9Wl53fka9iV990g3v8J41/WjkUM80yvT/aMHwuYgM
	kHrcM8Nnp7Le6zqcNNiQsoYjHRq5XWIXDrw4KPWYWYo9iLccbXXgYYMxSH+UmVNRVW3iCEibzSSqb
	ZApESuNba62tEPz1+96wNQ9rqOA3Z7Uc86f8HwEjkbRd3LhWHheV72oIdmcJVjW6RUs/vpWHy5zem
	DSIGr0xmeCIAYtiDNeJeaCRCsCdlu4YCeq+43lEnom+mgCCFXFzaj9l0TMW94zukM6RzQXHxjsDdx
	TeErszhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Jt-000000027ik-0sQq;
	Fri, 11 Dec 2026 22:42:29 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Jq-000000027hx-0s0Y
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 22:42:28 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-67db89857abso1710234d50.0
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 14:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028944; cv=none;
        d=google.com; s=arc-20260327;
        b=TXO8RPd99oScFja1LlMNKtIKzkOGTcJM2YOY/IpiubYGiToFAY+h8S8uACBeUSlBjQ
         klC/X+CV1ht7dYoMe4TibTjfSBsuN4XdjXrfFuf4N2VhkSY+v/kur0lXfUTluJ9J3UUA
         BDScpPFpNBfVPSbl4Z5gbfF3oqsLoxt2v+sLV6oEt1SM7zVk+WiwkoP2FI4bgh5091Ha
         0e5T4OhOb+SaUEr24isCkhgebbVYDwVdXtDBMVXx/GD2tpl/Wa7w6zrIbX3UpUsuOP+t
         ltadAhL7ld7s4nfEuxn6H0bWKTTtlGjwKhXAG3E1WlllXXRg1UzJ/kt4ngt2xB573eTY
         yukw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        fh=Uros48zrXwiJYa0AGF0sytvIxNekGogir5YOPXWifk0=;
        b=IqwV0Qc1+z3Ym7QO6oiUiViCB/+qxAAZ60B7aXEaY8yvp/Ap2AxEmXrs6nJnosayBB
         tB4+eT64Nqhc0aeapILlKM5Y7J3SKlIXst7xbTxq1lT9APZ7xK4tVE+uo7ogwtLAhyyD
         9JVJ+ynpTKgNrk/RFpk3sRTp3ZRnF4DDa+LIXmgju4L+5rBwBca1FM3ZUzf/2JsN7O9D
         3J+jyUYtGgKVFLsnUJFL25qYn8P9dtZgW6Q2FX6obUDg4bWgWRX8ONy1DpyY3/EvYHi+
         iSeAOiJllQpscEe7uFTZee7L3W5amwGltqIagRcxyPL7Vc0YeRN3ComWSNwHDqOMIcyk
         GWLQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028944; x=1797633744; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=mFOdgoiF/FnY5O25hW70ko0wOe5Ku/JyfJiZeaTMEi4nZ0bJvNM/PfHJr8oi4rnr7P
         u8k2gtBKXPEE05ZdIdqQ42X1nY9ghE4us53PDisy6shLNhU+KUQdtW9JfER4bzKZDXK8
         WFRFJOPvsRqH1umeFXCRX4IiJUD4ZeiVjj+52ePCeCY+qjhKXZXGx9pmNbNSXLrsxudB
         oAsH2xpG8U+tcaCWYuGpMXr46L3h0+kyashJ/0SYV29g7/g4X1ihoOB51V8lRC8P2SsB
         2rACw/8hC9bCx2hCtXVxRWYa9lTF6dN39tG0XXkuqnM27BfK3MijLsvXCk6KOx+LGrAK
         SpCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028944; x=1797633744;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=T9CrdFIIwYtiVDNzwydc3QG3QTAASP5GfmM7XQ9NXnhywwE/vlFpie6HMnT3/xM1L1
         lqLuiyQhzEqYRI/pAURk0gdoMbyIwqME6+ZS3Ns4pHZonJ+awgIipapQbAgYsKHM7QCZ
         yTnpLw5/XBVWNzXF2mxX2aWDjN3eNuWLBPCEB86cOMtIhumPlES688aZ6e2W65mPwWXL
         QKntYSXoX5tjtvCvbotQbawrMgxe0Uwazws0eqCNGuuX7at5WhofnNeY7DzHfDpWdumY
         SNICjyMhLXB4LcJ+tD02vyL52c+4EEjpYDu8QktIPhDuvcPtqWxUxHXCCFP82+mTdF7I
         wkRw==
X-Forwarded-Encrypted: i=1; AL+hErH9u+btBQMnmWF/wcf9mhMdL3H25N+xKfJND4h786ZdZzUCAoUCOOTYwrmQ6nHzdxHvJrC16cHWHhUt7g78Aw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGvAoZrZAqqABjnfGfykHQn68pIC53BszhZCnUfOzXunpdcLNRi
	SvSgVQjhGf9Q+UdZXlAL/leCV5jV2MP30onAjI84Jym29YaG6NQoPRgJECb5RyONEGJgxIGBHN5
	o+GRG+uFLJtE/BD+wfxmQC6UHl7uMQBQ=
X-Gm-Gg: AZFdTZeip/LNAiIZkPquFdtFbw9/L8riaAP5sb9hYo49h8bFhAXFujQtDpEfJ6PvoF6
	mcN23117wheImDaeb0ajuqOvbbXag4/aaas8+Ye794n1gfn2VAi2zeDuOwaEboI73AQpfu9INga
	AQnbPvGfztfj/EIXxAp6W82YVviuQS1d0wdGsm/312Dm5+RbFTk+FtUySV0GDzEOyjninWzkY4m
	U0fQWMmx0koryI1JuiMAHNPxsapezFnyqYjtqVc3BgQXBYFQ6e97XOWvZJwatz76Y0f7SbMSXmV
	vluGvIxppDSIL96CQuLEFpBnolpe/mSHHN115qPTdA9PqPwOiZJlblwb41RwX//0RoKC4P0VO2Z
	qygzpWXDwVhxdvhG1yI7IwKTxaG7TtS6MwMmG7lJkehxWgfzIFfAPXvrSFD6Bfm7CdXtCvos+6E
	/nKN0g0ouJOR8LwQ76crHIgr+jWTWWoPvM+Rzk0qmVHhndGSn0tF+jetD9C/nqoOsSQrVnXE/C7
	dsiq1enWbeW7KwS04lGu95oBCICr9Cy6RqjPMFCXw==
X-Received: by 2002:a05:690e:4388:b0:677:cb43:4b3a with SMTP id
 956f58d0204a3-680501e6c22mr1195586d50.156.1797028944517; Fri, 11 Dec 2026
 14:42:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:42:23 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 14:42:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 14:42:01 -0800
In-Reply-To: <179702839082.3307.10475762083942759217@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <179702839082.3307.10475762083942759217@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 16:42:23 -0600
X-Gm-Features: Aa3M54pWaaJ6EFO8YKqyieEcsl763WxegkM0Y916SH77rD7mUcT941C91aXYfik
Message-ID: <CAKb52UT4dMsD2Vr9UiU0N1LN6j6OdWOkhLfJ0a939xL4foP8Eg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 0/5] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	Sean Wang <sean.wang@mediatek.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
	Alex Guo <alexguo1023@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_144226_523432_41A4B046 
X-CRM114-Status: UNSURE (   9.06  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime).

I found both issues by code inspection. I tested the fixes on a ZBT
WE826-T2 (MT7620A) with the board and DSA patches applied. I don't have
a pre-fix runtime trace for either issue.

For 1/5, mtk_poll_rx() used the descriptor's L4-valid bit to set
CHECKSUM_UNNECESSARY even with NETIF_F_RXCSUM cleared. With the patch
applied, I toggled RX checksumming on the conduit using ethtool. In
each mode the UDP socket received all three valid IPv4 datagrams and
none of the three with a bad checksum. That checks delivery. I didn't
trace skb->ip_summed before GRO or observe bad data reaching the socket.

For 2/5, mtk_remove() called mtk_stop() even for a down MAC. For an
up MAC, unregister_netdev() could then call it a second time through
ndo_stop. Each call decrements the shared DMA reference count. With
the switch driver unbound, I unbound and rebound the patched Ethernet
driver with the conduit up, then again with it down. There were no
refcount or phylink warnings. After rebinding the switch, all ten
pings through the WAN port succeeded.

I'll make the distinction explicit in the next revision.

Thanks,
Gleb

