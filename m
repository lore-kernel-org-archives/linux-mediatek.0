Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D79606A337
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eiBU7vnU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYkc7g70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=; b=eiBU7vnUFA+F5ZFgkIg1ddnvYq
	6J50dTeXkNukv0xPtjMGXv/AlvKgHFgLcSv5DajWrU5LA6V24lOJdvjMmmaYlSK+HjTlFR6V0sb9x
	JpNpJY5LXrntjqGvjkPo1izFIItNjIiKOgMv5J6C36SGKNXazGq6Z91n20kJX6VX2tLbSQSMO2nDs
	w9OfABwhIYDw7xklXUWFk7m4Tx2OVUjmvaaFmjfiwcG0a70kc33Hye0ZC0zBz0RYiaqrI49t5K5F+
	N+Fwx8r4MYYHxZuoKrPkhfTdEKnJc4ur6sfpdZKwZ8uVLJ43OCwu3Y31JHN3JtVghC4jzXwAnqP+w
	ksunrw6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcjN-000000080tO-2giZ;
	Mon, 21 Dec 2026 12:43:09 +0000
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcjK-000000080s2-20Sy
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 12:43:08 +0000
Received: by mail-qt1-x82e.google.com with SMTP id d75a77b69052e-55eba406428so44468971cf.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 04:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856985; cv=none;
        d=google.com; s=arc-20260327;
        b=YkXPSLielp577/ddJ1wPPZ6XKP8emuop6bpQkPitQf5On5psORBEI39kjQzy5enFdX
         +9AxRtcCqNJI+tf7iyJ0JakJoz4JyFWDOy1HpT8C/0HGjorBtJ5sz48arOWp9PQFEqZ3
         xBDvoJ8+tCnozmaSgSPr5TjpX52Uc789xZPBR1dRYNCmZ93QCM5+MuIVK6Z9TNMIaSNX
         Tk3G7QMtWMWdaYju8aVHMmW27WieUo6hj8bZsdN+y7ogoe5/Byf9R3J4miMHBnY3ntL9
         lq2EiswNC2qNgcQC5GabbXiNZY2MBFZFlJtMkvS68tFCruoJALKbzugWi70g4wsSHZ7z
         yUYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        fh=jvK0+LsfbYNXJJs03dkpFW61nmGcSlDgXFFR2b2LZOo=;
        b=siTtwHJ/EDSrCl6mIhEFdvIBbO+iKGCraWhzKUjoBo27KgBwcpW8HMCMDphlN7EgP1
         L3Nz2wDUbbakwpetgCpsROWkPvP0+fa1vW8XqE/eOWMTDE74u3J5rZHgbdzpxwCnmfXg
         ixGm0M1eGrg1VEbIJJDU0QFlEI5hNzYDZRiQcbuzFEnfFNsqNryiM3vmlxtZNjxZyoiE
         Nk05D63ulyWgIPyoH+RwyKlMSS+a+CWRFw7uniJxYVO5bpXxDu0kZ8UM6D2iPwwFaOT5
         4cH7OtZfiLSWMAlKcoVgGNVYPNN1lcDD97ohVRbajOg+PpJBA19RbCww2vNV2M7G5mml
         hijQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856985; x=1798461785; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=uYkc7g70A2Wag/tbMw6iqyHeaOF9AOz3G4KUtFd9JUSuVudiwKJ8hsTfQD/cnvT2ki
         nxLsmNlsG6idQkVBVSxrhQeufbDFFtQleDoOu2OY31zTwIIlvtcgmcPgXp58HZzEQpaO
         r4Q4ZhVtbpeeoQUI0bBI8XJTPho9F3naDKYC5OUTyAgBH3SEFFg/W4NMnFFRQpmL227h
         WR499WygyF+XBW8Bb4MFAgKAvuggFYD/QBAUnb2DzFRTgJlWGoMgdnX0y5jmsG3xBLfO
         +/ZL+9QoJsC8xNpgxOQA9EtE2Sh+wZfohu6pU4OPkNFBkkhoHktJjcP3r0+hTXYUw2fg
         Iqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856985; x=1798461785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=GE1Kjcdhn4CGoTeC1CiF7bWQUr6deOmR6AmekgHaoVkAU4tRl2H+D2kXQJpOMGHWQ7
         O+R3rqa025nsNkD/bFBhMuVx0+U8qdB+9vyiFhe1ehYMRr8xFRUk+5j27BeL/koInlZF
         9X8Wc8EDV8yWB1g9epOq+wmSBcrhB5i+Zc1aJ3cUeic59iZoBCo44oDXAHTCF930Abt7
         MhTOwcKt+YqtuK0d/X57CGHacYSoDl/+F52Yq9f/kpurqhYCyGab5L4haZhrUViEqUb6
         ADATFIJUy0My9Tl4CK8SkpJJeUOGxw39o3QyqRRZfMx4tvnaj2+i8A4cNxFum/GDyM07
         /L0w==
X-Forwarded-Encrypted: i=1; AL+hErFgA7f59c6H0CU4WecOGNzvupMMK8b2VwFVUK5rm4B2Rj7OBNxfcqFbQJtOftQtnlrD1VgmeazVhJ1JBRvhTw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGTAT/uht2cJRvLWK0OOAhxhJCugv2lghITUZQr6IlfGbBg5RBg
	FDb1SwRJdHsbOkdFrxhPGTGSaE6qFEXSPh7dQNMiRjZRvdN/D1+BuroVao1OZojeW2dpBM37AFE
	rbQGgRFe/yx48DETxJENU/0jVjHsuRg0=
X-Gm-Gg: AZFdTZdmtb1b4/fg9nfZRqDh/opGJMuR/fu+tcpC4QXKPzclp7VwWuOX+0xj4oKW0dE
	Wq7hv+8xTpZl7vAMk9+SngYH7vWEzBPHsZHgQrpXrvSfkczcQUsQj7vAXc0HnwCBHtdvcyUsjYQ
	k2LdD+alyG1XljOxoa9pybriFMdiOYoXL5rsaVTAXEDTExGKZL5L2ee5UrJwD3Thx2uZmixs8BL
	kqRvq1y+BauF7QsEnZ3cLFNCYY6KtuYRCgsP55pKucHVR+LMLD3Ftp4epBjFUClrIvFDuP86k8h
	PeUga8yp6pa1KpbqRRpJ+KI0eO8WhC0R7Sy+zrBc0SCw9wpknet7NoLqIawkIBvUPxMNGE2JYuW
	aqNKwYa7lmPvMMyuUbrI27NnCmFn7ezGSS0Cq4nem51U43aHbbmG06JPVU1dGU54EOuJo7cwaUF
	s=
X-Received: by 2002:a05:622a:5cc:b0:560:70d0:9996 with SMTP id
 d75a77b69052e-56070d09fc9mr104269901cf.67.1797856984614; Mon, 21 Dec 2026
 04:43:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
 <20261218002105.1141753-1-dcemin@nvidia.com>
In-Reply-To: <20261218002105.1141753-1-dcemin@nvidia.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Mon, 21 Dec 2026 21:43:00 +0900
X-Gm-Features: Aa3M54rqFn6U488wwc6ahsK0eATZffk1Q2s0sAZBVX4vGogUniepVeJMX-wNtZ4
Message-ID: <CAKr_iV5Mand8P6S3XC8zOdG2CeFTbmwjCAnXyOXSGoxNpjrDoQ@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: David Cemin <dcemin@nvidia.com>, Trevor Wu <trevor.wu@mediatek.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_044306_520933_632A0D81 
X-CRM114-Status: UNSURE (   7.21  )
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

Hi David, Trevor,

Thanks for taking the time to investigate these issues and verify them
on actual hardware, and I appreciate the planned follow-ups.

I wish your platform continued growth and look forward to seeing its
upstream support mature cleanly.

Best regards,
Akari

