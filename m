Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EFB606A6AE
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KAIjtMOJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB5dpFXI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=; b=KAIjtMOJUmH4Pp
	N5UbiY4yINBTFYab/CqbrrL1dDQ9Rpbinp1exnlVijjF/tQ+eokWy1akeTnNTL99ZO/gfUfmpIAkD
	KTQeAhT8920yfdYCqUHT7SgsO/zy/UHKTYghGgrRiNnZUq1gATX691gMH+gIo9m8bH5yKYc0qpG7z
	z6paw4uMYiI+GWddq8iV+GOCG/p1BkK2cQB0UYvsN4xJMc4SDfuRxZD2il4U9tOHqVYpiSstZxvRY
	q0lFgZ8QJ3JADuEuOOevFKuctBShVZkRUyHqiD2x9JMAWl7+/opjEphoDRL6SHEztkCxMvC1GZhUx
	k8oco36VPmldLzHqJo0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4c-0000000Gxk3-41pj;
	Fri, 11 Dec 2026 01:05:22 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4a-0000000Gxdq-1gx2
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:21 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so109894b3a.2
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951119; x=1797555919; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=dB5dpFXI/o91mAwjvowbkMeAaGEiiTJsltuf4WTQEzQYgCKDUlOilLsbpjfJzaA/AG
         /0nzU9V8ckcARZdzhzIHFsdLvDIAT01J2jk89bjtbybnFlSWdMD26WGQueyfXzJ+nQhe
         f30HN4CDoo2SQKpuoBlECSyY89oLx0dcwMrwIc/vC3fx1mosd8PwLIy1VVnlGxFUniH8
         GbyW1zCBpm0Ua4ix/cejqJUe25lhHMFqm4Llh6a7gnYQCPFANz5GqWhH6HEtw2qyHEjA
         WQoDeonl7kaZfekvJaAsh3T/uMIwD2X+rSY6kgxkwtMUfFVMaPv63vsDPMmOwsdjdQ4w
         zFXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951119; x=1797555919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=z3hIupZ6vBSGWAkzogZilPW12LNRACAy/eoqBRH3FanUJSkcR9nERCrHnZDlLjdvTw
         7Jr1p782tZO88Ab6W4l6tkjtSm+3ApqYCeQhi5olA076LcwRJQqOMJlln8XlrEtT900Q
         g4KAbBatsPrPpihuPdC8rGPApb5o6wbWDTcrLDYkN/eDT8NETR+wEu5ApeNl5LaCq8/s
         DzZp7Ah08qrVJw9PVFLpaUVFqB+cwFnk1ghHdYwHq8RFnvCNq/5OQecDRT1m64bl/YbU
         +0kCgw2gILgt4s0baox62EuMo9OsP9rx19Tp82Vb7J6LKtpGh3B1Wq2pVe4+lGHorKC9
         ha8g==
X-Forwarded-Encrypted: i=1; AL+hErFPMnFmU2zXZeKdovML/Bj0fk2oPvusVhZKDrOXzsnyGhAuw35LrmjGY4azm9l2AZ9MuymjEOA2/Ro0AZ3ceA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFD5LkcTcNndE24wjU26mi9gBLxTZFqGlJSpGJuIqVQIdcJDm++
	33E1ZlSkht3ZuqvNoS2DwSaEteUoqHjPtQ6URtjzJ+B+3nnJ31oQldyh
X-Gm-Gg: AZFdTZdDF2+HzzIiXlVHjFzRvPBDLDsdGibsuEWy66jrFlD532pdnVKQ3YIXFOs7Hud
	5u8bE1EGR39TwYj6P4ShZB+tiDIbu5CEHKD5rYT8+cqa/pVgSyu9jYv+Va3c13mqgTwVQn+PKMS
	OefuUckyUUfEHGxeAAlAUvZwc3k1MFDvAei4WF6zlAmQFgzcDsM84KXKZNxf8ElLBHHqAqHvo2y
	khGVuxwJJ+tSwgTGASWH8fXvzsdy3XLD5kYlRjmaFhrFBjtUSQclLUnwNxIgL+FTkUUgNGPGb5l
	xxRropw+3HUg+LuGsdGSNlSemAS9oEobBU2KG1xFso0i578WrPnHyY3J1Zu/cQXfI5/KoQgqfCp
	Bn0/ZceRe926IFvARfaXfs+1sr2X3jJx05ESpXEjvKodZJzVfQdRBu37ivCQ+03HN8QDdV4W85T
	eSyMHDMQBha6ys5/fKj0DT2YbWsZWYo2gw01TWzlfWvwgbr7Qq5b62TZG0wW857isk3FzJYo8KY
	vQ9QUT/vYOhOZaO1aWLaSVr714qGMiXgGzBfkjY41ypVz/6yMpD4j/WyuuJrftUEon8VPRyu+C6
	69huVU21hT4Q0fzGbSOoghuqVwrNCDXe5F1dezP/Uc2Ayi2gudMOnr4gQTbzfGplFbsRdmSwwcQ
	uNcecx7BcTjDz2e3iI6NGvXZFepBGMZf4ZwbHbniNEvs3/wUHy33yQJ3PJ/tcspedaqfp8gAAOo
	Yeufx8fwVg6rpLRU/+dum8PwJTRSJCpVlnLekcVbW8doG14GyQcHiCkR0l1J8=
X-Received: by 2002:a17:90b:568d:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b8ba1c7245mr651896a91.6.1796951119306;
        Thu, 10 Dec 2026 17:05:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 6/8] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Thu, 10 Dec 2026 17:05:03 -0800
Message-ID: <20261211010505.625785-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170520_446302_5744ABC2 
X-CRM114-Status: GOOD (  12.65  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Skip the calibration work while scanning, and don't queue it again
then: mt76x02_sw_scan_complete() queues it to run at once when the scan
is done, which does nothing while the work is still pending.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..0ff44d8020e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,14 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1


