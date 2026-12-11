Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F21160A260F
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 13:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nuOaJgd2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2clW3Sx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=; b=nuOaJgd2YROG6S
	DE13XmIAq7W2cZE31xRHYHAKwO2uucu3ngA4f5VF3VipFDp2Lspqy4qXb+aK7hmeg8WYWVL674JIy
	OY8S8mEDrBAnwuTNIHSKSWmf0fvAUTpmjvQIeDB2FFM8IZrLZeP++tun7ZOCnQDKKZErQ8RF1UP35
	kgsQsRrG+pOvOB43FeYVhNtia4Yw1G+4GadnPFEJTA39juBzIenm0jWoHIZ/feHk8VciC63A1OX8g
	3/rIyk8Q1cO4cOhbFZ9LeVqzmFg8We5CUJN0QCyqdo5WuoQdbNp3yExhSTEYqzdZ7UWwDM/LMxZwe
	v3BGPz1LCtzQOf4vA+NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0ev-00000000njH-38wY;
	Fri, 11 Dec 2026 13:27:39 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0er-00000000ngr-3tjP
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 13:27:36 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so607256a91.1
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 05:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995652; x=1797600452; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=w2clW3Sxw6ctNuV/mH962XRDx8Vf2rmlHnZU/+kkmEDTpwKbCeit6bASH5Gk5W+OIL
         4M3qsZuymDSUVTlkCIKRQEUjC5/uj2LRqofr0hu089aGmCmTk13JjgF7+/pStn9W4EdJ
         MeTRlPjUetRxyGhp4iNCwjyrbvcCjFc4lFY7Bnsjo6Rr4BwVQeUao/CjEBIQjl8vmwMu
         ZKPNe1L10HY7x7gHYiDM8F+cx5tKjGh5MVmtNYFz00X2JkkeSC7UxFyGJFwtT07HIQJE
         xwpx5FKXun7bM7g3v0j/kTWoj238TtuM+nhKFodeMLK9vmf5OVrxOUpfsfkb1IpoTUt4
         BqFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995652; x=1797600452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8oWgPOt9Eyp1Vh7b1P1YnsApn+b/n9iDsdJQRTuGpM=;
        b=GcGMd+PP1X4F95RoIrg7LWQd93n20FstlG1t/qgAGxVj3CjXblukxa94FyYF5tSnth
         b4oNSMhfkPoJDH1CdPDKHCRdJF+4bi4Eraw8CB0OfA778RDGwdcgbfG3+uOkuOyRBZ9H
         U/2nV1ZDpvwGKeguhVW+JX8GeAjeVMdjNL1MWKUjkEUaVfveoA9LcKZlNlsGJR1IcDoe
         EzgeaqgvtJagKn/Bh3zKvrKKjFADF7dQAKfGn1hLUn+E1TzzzqVMqZHjzl6Rxz++9rt8
         wIMZHROKIRboEVqV5YoK4IRBjwgOkaGhjeQKPjOYQCXigq2G2DhkHsXS0gJcsapgDzgU
         JtHA==
X-Forwarded-Encrypted: i=1; AL+hErFp1uGk4Jw71F5KVJxOamTUE82tIBi0XQcXd2jeaQRpCO4Bcsjoh05fzqmRKVMxpa1vsip3VCOi6HH0zbtBGg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGiat5cSFVRBE3NqOg3h09AYweAS/KAF9S+R+s3iFt1FuFPlg+r
	Xq4TwyAud2dsqOEYk0M84OFlcrDZ2iuy49NNFrs0vvRM+i9RlwNveKbf
X-Gm-Gg: AZFdTZdeWsOZJGhsuNTKA0keKPnRwuEIZdgZnkisbcZZ6zZA81xpriFfFF8ToycZ682
	KjSzIyxQ5BdRhlJJerr7fKPW8ga0u+GtBTY8+rG0UEWCnU2Oux1OxJl7rBVbaNK84fWko0WhQQf
	9nhYgZXThbZZn4uvcAFibuxTtXkUwq45XoM539j3pg8SmnCB0VWgW01jD2OevriAxsfmxoS1+xl
	qd0w9GO/RsHJ41s7tnf7ENG4HoKOH7nA3UvpcUkjq8y/7+8yzZPGe0miSu5MQbm8gcqpeTguILy
	KsvYZuqqbAWubC0FbiRJuk6XaodagKIOyQhhxHC6lipueimQy89yiuXWklDeqe6VqTRKXq3GSQc
	4G+3zpvv3+KIkgPYKYElRqHCq9gqOVDihaqNCI6gHb2VmLZn9ZxBxQ2dQsW7B5+wT/PTgfD0kpC
	N1NpqRt+JRkozSdd0adfGH2PzwS3X9wx81emkyRg6s4OJnBG7Fwy/DXmXXynnFLqsgSJqB8Xf59
	/akc9d6Pnt1TgSlBj167mbgmvLJWMhWdRs1+lL2a2q8nuES+mo9kwfZsYpz7UpaX9YxLtBdSPJD
	tpg/QOKGmHFl7LSRm0QVtoazt5qtNR6kRVAko7KnjP9mzYU0slhdUP/hfSG8ANpKUAEGc2V/fwV
	egofmiNSzTccyfVrzf2MPcI8h+WoZ
X-Received: by 2002:a17:90b:1847:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8ba6dafb6mr2099208a91.19.1796995652275;
        Fri, 11 Dec 2026 05:27:32 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3921910a91.1.2026.12.11.05.27.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:27:31 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 18:57:13 +0530
Message-ID: <20261211132721.18564-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
References: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_052734_018766_DB09A732 
X-CRM114-Status: GOOD (  11.87  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Mr. Eyraud,

On Fri, 2026-12-11 at 13:56 +0100, Louis-Alexis Eyraud wrote:
> But since you've sent yours first, I took into account in v4 [1], that
> I've sent finally today, some of your mt8189.dtsi changes, so it would
> also simplify your series on top on my series and only have to deal
> with adding your board devicetree.

Thanks a lot, that makes it much simpler.
 I will now rebase my change on your v4 and drop the SPI and watchdog label patches from my series, so the v2 will only
have the Tarkin binding, the board dts and the hw prober changes.

> Out of curiosity, what is missing for PCIe so you've could not enabled
> it on your board?

I left it out because, I saw the whole SoC freeze when the PCIe controller was
built in and probed at boot, with both T-PHY v2 and v3. Later, when the controller was built as a
module and it loaded after boot, it worked fine and the Wi-Fi came up.
So it may not be a real problem, tarkin has a MT7925 on PCIe, So I will try it
on top of your v4 and report back, same for USB with your usb series. Thanks!

Thanks again,
Aryan

