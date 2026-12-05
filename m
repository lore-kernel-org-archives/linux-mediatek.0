Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25FA606A322
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H2v97Hyq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlqMZz/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=; b=H2v97HyqaH7tEI
	47PfZtb/F91BUFxvsW/UC1WHmkCyZy0oO7Ezqe2V/MT9TGY7Mzp1UkL8jrPCb00n3JHay49TOn7gi
	6L/Urx4z0Fl5X1ekw9k4imR8cJTg0UvzuV4x7ODFtSxO1lMrxDQiC+Vxx7RlqfL960t6ckr8F6pbH
	ylrgeZVoFQ+txsOQBwyTBBBo67MqIlY/P8XAxDDoz0Gwez+VCa64xMgOQle5wc0KMgfbJJigkCTyf
	QSfzDWLNiZdlpvLBhgO+Cna/tZtlwaf0JZhxOUPLk0n0DtqghGO3omjNXsaEYgcJ4UoOTlpTao0uh
	zNVHOj2T1UUkLwudtrDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTT-00000002hEF-3gkJ;
	Sat, 05 Dec 2026 17:23:04 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTK-00000002h4A-36eZ
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:02 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce12248de51so831321a12.0
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491374; x=1797096174; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=MlqMZz/Cgxj8dgfLTaZW6212ZlLq3J7J1uYSW3Haocufark1I8/n9ofo1VXzBw7Mko
         ADAkjZ/gO9b2TiNk8EMbsb3eelH4KOwtgFPfH//5c5ON49DUNmaCgY65WRm+f+mUoBO4
         UTHW4iSG1y0mNrxqVcBL/l5n2wYkV0oBopjpd9EObDJkeMOhnPoDUpL1AYt2tCYhuzo2
         yIn7Jed8Qco6pr5sMzxKyk8Z+6OQJWwbrWFcwR0IUj4r8ZbdnEiQW5JKTuwM9/fv9OQ2
         el7hxSZ8CV2UXB2UQjgqNV3e5YhvTD8dEkOwjgCnvKk2/C4RnDxiyrHyQ5mIsTtULBO8
         AgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491374; x=1797096174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=sEtNa0LPJ+xmtxStvxyjcbMqUzdB9tFLZIoaZIsLJ8qJk8jxeRnHAWQf0bIImFJM0C
         9KBV6oNu8rUVqDlq2rtj8D8I7As+DYfk5IkT08hqDe+dU2BcyWIZZ/og2lgwMjLosWce
         9jMhTbW4AexIAYQaEL35LrIwUNY4Uf3m6tWgzfACU4WFeBAQlA3zUQKz2oWoFzoiGbJV
         OwuBRyjm3rzqiaMp90VF9wPVyL9xAUfQTUKIP54Cl30DKz+xsrlWwM7zafXBTtHTVerg
         +5+QSEK06tthe8I9QGB9YT5sHWt+TwQ71F+z5pEq5IteTwwl90Phzx48+96yT4eRx5sH
         fxvg==
X-Forwarded-Encrypted: i=1; AL+hErGC/F2aYpokcM/Pw7AyTt5ag0R9rMenEYfjGlZ9dUR0b1JqEwBUDG9wEOtAvmHGjptCZ8ET8nxqRIga6FQyUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFLcJRxhZjDf4xy0hTUybip9xe182dCUjuiWZ3k+gGITncnJEJC
	+euap2rkxhJuKPVQC4O0VGdUm6A6Xw4EX8pvg07TtsvlNSJOFL9eBHv/
X-Gm-Gg: AZFdTZcy8/gJPNbI6Mc++ZMR0x2XGBSA+eyUH+ZYe+onXYijB+Xw1N/jAZw8/t5yxJy
	WIjuIY1unDH2SGht6sg/pXkSK9TIyjV+KQDsd5kg06QAuNHopilLjzN+NJKEx4Vu2qfX84zQqN8
	jFg+tfc9kutx4qEuT2XbVtUZBSvW2ToABkzOjDfZDpBwqXUMEFCfWXlhqAI3JdpaMmW88HryH3D
	0H6JAqj60+A7z7z9i2z3pF7EHvlpHSGS+O8smtQq6I5dNFcYH4a0qAEpg99SNXbXxqdQRXpuBsh
	6mti9mM9vfoGZEmXtmHobGCm8s8KA2kYp7ZMnmXuo0QD0paenTfsz0PpYkYIuPQ03ZjKSxCiXVc
	d25fTgvtDJtwHQ5eTklHX98voZhA1VoddKN5PCGYIENyyVqWxrejffudF1kZDENdhDwAEAUGnhU
	CLnnAEv6craNfXpxv+m3i3KAxhY5bk9wEy+6jcyjuUsNzOauoxg3ZCaRjAz8Ntulg7K3JBDZW98
	WaKGplcVnE6LrGAlPhAM8CDZB1SoDpvJGkPAqwYiVbNXi1fqohR0P0IMpSFGxn97O2HvpfEV/ec
	7ZRaIo6mqcZI35ArStVeVcppxVg+36qa/2c/WA4hbKMqENDkVYVmzeJ/OXN6sXrZB8cloZDcZWS
	WYJ+VmXyt17ctzZxjeGlqRhVJ6aeNwqD0ug0cN0rBb6nh
X-Received: by 2002:a17:90b:1d45:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b5e054c21emr5171119a91.4.1796491373749;
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
Date: Sun,  6 Dec 2026 01:21:46 +0800
Message-ID: <20261205172152.3142989-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092254_812851_94123215 
X-CRM114-Status: GOOD (  11.38  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for RT3883, which requires the fe clock.

required_clks is a u64, but mtk_probe() tests it with BIT().
With fe (11) required, along with top_netsys_warp_sel (43),
the probe fails.

Use BIT_ULL().

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 4099d7c426..83a829bfa0 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
 				err = -EPROBE_DEFER;
 				goto err_wed_exit;
 			}
-			if (eth->soc->required_clks & BIT(i)) {
+			if (eth->soc->required_clks & BIT_ULL(i)) {
 				dev_err(&pdev->dev, "clock %s not found\n",
 					mtk_clks_source_name[i]);
 				err = -EINVAL;
-- 
2.53.0


